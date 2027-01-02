import 'dart:convert';
import 'plan_storage.dart';
import '../models/todo_item.dart';

enum Bucket {
  daily('dailyGoalsByDate'),
  monthly('monthlyGoalsByMonth'),
  intentions('intentions');

  const Bucket(this.key);
  final String key;
  String period(DateTime day) => switch (this) {
    daily => day.toIso8601String().substring(0, 10),
    monthly => day.toIso8601String().substring(0, 7),
    intentions => 'all',
  };
}

class Plans {
  final _storage = PlanStorage();
  final _data = <Bucket, Map<String, List<TodoItem>>>{};
  final _dirty = <Bucket>{};
  Future<void> _pending = Future.value();

  Future<void> load() async {
    for (final b in Bucket.values) {
      final raw = await _storage.read(b.key);
      final records =
          jsonDecode(raw == null || raw.isEmpty ? '{}' : raw)
              as Map<String, dynamic>;
      _data[b] = records.map((period, rows) {
        final items =
            (rows as List)
                .map((row) => TodoItem.fromJson(row)..date = period)
                .toList();
        if (b != Bucket.intentions) {
          items.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        }
        return MapEntry(period, items);
      });
    }
  }

  List<TodoItem> items(Bucket b, DateTime date) =>
      _data[b]![b.period(date)] ?? const [];
  int completed(DateTime date) =>
      items(Bucket.daily, date).where((t) => t.isDone).length;
  void add(Bucket b, DateTime day, String title) {
    final now = DateTime.now();
    final key = b.period(day);
    (_data[b]![key] ??= []).add(
      TodoItem(
        id: '${b.name}-${now.microsecondsSinceEpoch}',
        text: title,
        date: key,
        createdAt: now,
      ),
    );
  }

  void move(TodoItem item, DateTime target) {
    final data = _data[Bucket.daily]!;
    final key = Bucket.daily.period(target);
    if (key == item.date || !data[item.date]!.remove(item)) return;
    item.date = key;
    (data[key] ??= []).add(item);
  }

  void delete(Bucket b, TodoItem item) => _data[b]![item.date]!.remove(item);

  // Coalesce rapid edits and retain failed buckets for retry.
  Future<bool> save([Bucket? changed]) {
    if (changed != null) _dirty.add(changed);
    final result = _pending.then((_) async {
      while (_dirty.isNotEmpty) {
        final b = _dirty.first;
        _dirty.remove(b);
        try {
          await _storage.write(b.key, jsonEncode(_data[b]));
        } catch (_) {
          _dirty.add(b);
          return false;
        }
      }
      return true;
    });
    _pending = result.then((_) {});
    return result;
  }
}
