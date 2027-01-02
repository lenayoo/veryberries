// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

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
  String get noPlan => '일정이 없습니다.';

  @override
  String get enterTodo => '할 일을 입력해주세요!';

  @override
  String get addToday => '오늘에 추가';

  @override
  String get addMonth => '이번 달에 추가';

  @override
  String get dailyGoals => '오늘의 목표🍓';

  @override
  String get monthlyGoals => '이번 달의 목표🫐';

  @override
  String get today => '오늘';

  @override
  String get planner => '플래너';

  @override
  String get intentions => '다짐';

  @override
  String get tasks => '할 일';

  @override
  String get goals => '월간 목표';

  @override
  String get addTask => '할 일 추가';

  @override
  String get addGoal => '목표 추가';

  @override
  String get addIntent => '다짐 추가';

  @override
  String get edit => '수정';

  @override
  String get move => '다른 날짜로 이동';

  @override
  String get remove => '삭제';

  @override
  String get weekly => '주간 보기';

  @override
  String get monthly => '월간 보기';

  @override
  String get fresh => '새로운 하루의 시작.';

  @override
  String get win => '작은 성취 하나!';

  @override
  String get grow => '포도송이가 자라고 있어요.';

  @override
  String get done => '오늘도 해냈어요!';

  @override
  String progress(int n, int total) {
    return '$total개 중 $n개 완료';
  }

  @override
  String get failed => '일정을 불러오지 못했어요.';

  @override
  String get unsaved => '변경 사항을 저장하지 못했어요.';

  @override
  String get retry => '다시 시도';

  @override
  String get previous => '이전';

  @override
  String get following => '다음';

  @override
  String get reorder => '순서 변경';
}
