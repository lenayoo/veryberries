// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('ko'),
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Very berries'**
  String get appTitle;

  /// Formatted month name
  ///
  /// In en, this message translates to:
  /// **'{month}'**
  String month(String month);

  /// Formatted month and date name
  ///
  /// In en, this message translates to:
  /// **'{month} {date}'**
  String monthDate(String month, String date);

  /// When there is no to-do list
  ///
  /// In en, this message translates to:
  /// **'There is no plan ahead'**
  String get noPlan;

  /// Please input to-do
  ///
  /// In en, this message translates to:
  /// **'Please enter your to-do!'**
  String get enterTodo;

  /// add Today to-do list
  ///
  /// In en, this message translates to:
  /// **'add today'**
  String get addToday;

  /// add this month to-do list
  ///
  /// In en, this message translates to:
  /// **'add this month'**
  String get addMonth;

  /// daily to-do list
  ///
  /// In en, this message translates to:
  /// **'Daily Goals🍓'**
  String get dailyGoals;

  /// monthly to-do list
  ///
  /// In en, this message translates to:
  /// **'Monthly Goals🫐'**
  String get monthlyGoals;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @planner.
  ///
  /// In en, this message translates to:
  /// **'Planner'**
  String get planner;

  /// No description provided for @intentions.
  ///
  /// In en, this message translates to:
  /// **'Intentions'**
  String get intentions;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'To-dos'**
  String get tasks;

  /// No description provided for @goals.
  ///
  /// In en, this message translates to:
  /// **'Monthly goals'**
  String get goals;

  /// No description provided for @addTask.
  ///
  /// In en, this message translates to:
  /// **'Add a to-do'**
  String get addTask;

  /// No description provided for @addGoal.
  ///
  /// In en, this message translates to:
  /// **'Add a goal'**
  String get addGoal;

  /// No description provided for @addIntent.
  ///
  /// In en, this message translates to:
  /// **'Add an intention'**
  String get addIntent;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @move.
  ///
  /// In en, this message translates to:
  /// **'Move to another day'**
  String get move;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get remove;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Week view'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Month view'**
  String get monthly;

  /// No description provided for @fresh.
  ///
  /// In en, this message translates to:
  /// **'A fresh little day.'**
  String get fresh;

  /// No description provided for @win.
  ///
  /// In en, this message translates to:
  /// **'One little win!'**
  String get win;

  /// No description provided for @grow.
  ///
  /// In en, this message translates to:
  /// **'Look at your berries grow!'**
  String get grow;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'You did it!'**
  String get done;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} complete'**
  String progress(int n, int total);

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load your plans.'**
  String get failed;

  /// No description provided for @unsaved.
  ///
  /// In en, this message translates to:
  /// **'Changes haven’t been saved.'**
  String get unsaved;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get following;

  /// No description provided for @reorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder'**
  String get reorder;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'ko'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
