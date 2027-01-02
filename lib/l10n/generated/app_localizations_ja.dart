// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Very berries';

  @override
  String month(String month) {
    return '$month';
  }

  @override
  String monthDate(String month, String date) {
    return '$month $date';
  }

  @override
  String get noPlan => '予定がないです。';

  @override
  String get enterTodo => 'やることを入力してください!';

  @override
  String get addToday => '今日に追加';

  @override
  String get addMonth => '今月に追加';

  @override
  String get dailyGoals => '今日の目標🍓';

  @override
  String get monthlyGoals => '今月の目標🫐';

  @override
  String get today => '今日';

  @override
  String get planner => 'プランナー';

  @override
  String get intentions => '心がけ';

  @override
  String get tasks => 'やること';

  @override
  String get goals => '月の目標';

  @override
  String get addTask => 'やることを追加';

  @override
  String get addGoal => '目標を追加';

  @override
  String get addIntent => '心がけを追加';

  @override
  String get edit => '編集';

  @override
  String get move => '別の日に移動';

  @override
  String get remove => '削除';

  @override
  String get weekly => '週表示';

  @override
  String get monthly => '月表示';

  @override
  String get fresh => '新しい一日のはじまり。';

  @override
  String get win => '小さな達成！';

  @override
  String get grow => 'ぶどうが少しずつ育っていくね。';

  @override
  String get done => 'できたね！';

  @override
  String progress(int n, int total) {
    return '$total件中$n件完了';
  }

  @override
  String get failed => '予定を読み込めませんでした。';

  @override
  String get unsaved => '変更を保存できませんでした。';

  @override
  String get retry => '再試行';

  @override
  String get previous => '前へ';

  @override
  String get following => '次へ';

  @override
  String get reorder => '並べ替え';
}
