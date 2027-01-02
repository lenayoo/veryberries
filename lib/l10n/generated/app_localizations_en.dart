// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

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
  String get noPlan => 'There is no plan ahead';

  @override
  String get enterTodo => 'Please enter your to-do!';

  @override
  String get addToday => 'add today';

  @override
  String get addMonth => 'add this month';

  @override
  String get dailyGoals => 'Daily Goals🍓';

  @override
  String get monthlyGoals => 'Monthly Goals🫐';

  @override
  String get today => 'Today';

  @override
  String get planner => 'Planner';

  @override
  String get intentions => 'Intentions';

  @override
  String get tasks => 'To-dos';

  @override
  String get goals => 'Monthly goals';

  @override
  String get addTask => 'Add a to-do';

  @override
  String get addGoal => 'Add a goal';

  @override
  String get addIntent => 'Add an intention';

  @override
  String get edit => 'Edit';

  @override
  String get move => 'Move to another day';

  @override
  String get remove => 'Delete';

  @override
  String get weekly => 'Week view';

  @override
  String get monthly => 'Month view';

  @override
  String get fresh => 'A fresh little day.';

  @override
  String get win => 'One little win!';

  @override
  String get grow => 'Look at your berries grow!';

  @override
  String get done => 'You did it!';

  @override
  String progress(int n, int total) {
    return '$n of $total complete';
  }

  @override
  String get failed => 'Couldn’t load your plans.';

  @override
  String get unsaved => 'Changes haven’t been saved.';

  @override
  String get retry => 'Retry';

  @override
  String get previous => 'Previous';

  @override
  String get following => 'Next';

  @override
  String get reorder => 'Reorder';
}
