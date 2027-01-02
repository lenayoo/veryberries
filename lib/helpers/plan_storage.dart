import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keep each record in the keychain it came from. Locally signed Mac builds
/// can read an empty result but fail on the first data protection write.
class PlanStorage {
  static const primary = FlutterSecureStorage();
  static const login = FlutterSecureStorage(
    mOptions: MacOsOptions(
      accountName: 'com.verydays.veryberries.plans',
      useDataProtectionKeyChain: false,
    ),
  );
  final _locations = <String, FlutterSecureStorage>{};

  bool get _mac => !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;
  bool _missingEntitlement(PlatformException error) =>
      _mac && error.details?.toString() == '-34018';

  Future<String?> read(String key) async {
    try {
      final value = await primary.read(key: key);
      if (value != null || !_mac) {
        _locations[key] = primary;
        return value;
      }
    } on PlatformException catch (error) {
      if (!_missingEntitlement(error)) rethrow;
      _locations[key] = login;
    }
    final value = await login.read(key: key);
    if (value != null) _locations[key] = login;
    return value;
  }

  Future<void> write(String key, String value) async {
    final location = _locations[key] ?? primary;
    try {
      await location.write(key: key, value: value);
      _locations[key] = location;
    } on PlatformException catch (error) {
      // Never redirect an update to an existing record on a transient error.
      if (!_missingEntitlement(error) || _locations.containsKey(key)) rethrow;
      await login.write(key: key, value: value);
      _locations[key] = login;
    }
  }
}
