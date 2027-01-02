import 'package:flutter/rendering.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:very_berries/helpers/storage_helper.dart';
import 'package:very_berries/main.dart';
import 'package:very_berries/bunch.dart';

void resize(WidgetTester tester, Size size) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  final date = DateTime(2026, 12, 31);
  final next = DateTime(2027);
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));
  test('legacy records, undo, move, delete, reorder and reload', () async {
    FlutterSecureStorage.setMockInitialValues({
      'dailyGoalsByDate':
          '{"2026-12-31":[{"text":"old","isCompleted":true,"periodKey":"2026-12-31"}]}',
    });
    final p = Plans();
    await p.load();
    final old = p.items(Bucket.daily, date).single;
    expect(p.completed(date), 1);
    old.isDone = false;
    expect(p.completed(date), 0);
    old.isDone = true;
    old.isDone = true;
    expect(p.completed(date), 1);
    old.text = 'changed';
    p.move(old, next);
    expect(p.completed(date), 0);
    expect(p.completed(next), 1);
    p.add(Bucket.monthly, date, 'goal');
    p.add(Bucket.intentions, date, 'one');
    p.add(Bucket.intentions, next, 'two');
    final list = p.items(Bucket.intentions, date);
    list.insert(0, list.removeLast());
    await Future.wait(Bucket.values.map(p.save));
    final q = Plans();
    await q.load();
    expect(q.items(Bucket.monthly, next), isEmpty);
    expect(q.items(Bucket.monthly, date).single.text, 'goal');
    expect(q.items(Bucket.intentions, next).first.text, 'two');
    final moved = q.items(Bucket.daily, next).single;
    expect(moved.text, 'changed');
    q.delete(Bucket.daily, moved);
    expect(q.completed(next), 0);
    await q.save(Bucket.daily);
    await p.load();
    expect(p.items(Bucket.daily, next), isEmpty);
  });
  test('unreadable data stops loading', () async {
    FlutterSecureStorage.setMockInitialValues({'dailyGoalsByDate': 'bad'});
    await expectLater(Plans().load(), throwsFormatException);
  });
  for (final entry
      in {'en': 'Today', 'ja': '今日', 'ko': '오늘', 'fr': 'Today'}.entries) {
    testWidgets('language and resize ${entry.key}', (t) async {
      t.platformDispatcher.localesTestValue = [Locale(entry.key)];
      addTearDown(t.platformDispatcher.clearLocalesTestValue);
      for (final w in [375, 768, 1100]) {
        resize(t, Size(w.toDouble(), 850));
        await t.pumpWidget(const MyApp());
        await t.pumpAndSettle();
        expect(find.text(entry.value), findsOneWidget);
        expect(t.takeException(), isNull);
      }
    });
  }
  testWidgets('complete, undo, rollover and historical day', (t) async {
    var now = date;
    await t.pumpWidget(MyApp(clock: () => now));
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextField), 'Walk');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pumpAndSettle();
    for (final n in [1, 0, 1]) {
      await t.tap(find.byType(Checkbox));
      await t.pump();
      expect(t.widget<Bunch>(find.byType(Bunch)).count, n);
      expect(find.text('You did it!'), n == 1 ? findsOneWidget : findsNothing);
      await t.pumpAndSettle();
    }
    now = next;
    await t.pump(const Duration(seconds: 16));
    await t.pumpAndSettle();
    expect(find.text('Walk'), findsNothing);
    await t.tap(find.text('31'));
    await t.pumpAndSettle();
    now = DateTime(2027, 1, 2);
    await t.pump(const Duration(seconds: 16));
    expect(find.text('Walk'), findsOneWidget);
    await t.tap(find.text('Planner'));
    await t.pumpAndSettle();
    expect(find.text('Walk'), findsOneWidget);
    await t.tap(find.byTooltip('Month view'));
    await t.pumpAndSettle();
    expect(find.byTooltip('Week view'), findsOneWidget);
    await t.tap(find.text('Intentions'));
    await t.pumpAndSettle();
    expect(find.byType(Checkbox), findsNothing);
  });

  testWidgets('large bunch excludes monthly goals and intentions', (t) async {
    final plans = Plans();
    await plans.load();
    for (int i = 0; i < 14; i++) {
      plans.add(Bucket.daily, date, 'item $i');
    }
    for (final b in Bucket.values) {
      if (b != Bucket.daily) plans.add(b, date, 'other');
      for (final item in plans.items(b, date)) {
        item.isDone = true;
      }
      await plans.save(b);
    }
    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await t.pumpWidget(MyApp(clock: () => date));
    await t.pumpAndSettle();
    expect(find.text('+2'), findsOneWidget);
    expect(find.text('14 of 14 complete'), findsOneWidget);
    expect(find.text('You did it!'), findsOneWidget);
  });
  testWidgets('goal and intention input survives restart', (t) async {
    await t.pumpWidget(MyApp(clock: () => date));
    await t.pumpAndSettle();
    await t.tap(find.byTooltip('Add a goal'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextField).last, 'Visit family');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pumpAndSettle();
    await t.tap(find.text('Intentions'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextField), 'Listen');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pumpAndSettle();
    await t.pumpWidget(const SizedBox());
    await t.pumpWidget(MyApp(clock: () => date));
    await t.pumpAndSettle();
    expect(find.text('Visit family'), findsOneWidget);
    await t.tap(find.text('Intentions'));
    await t.pumpAndSettle();
    expect(find.text('Listen'), findsOneWidget);
  });

  testWidgets('edit and move a completed task, then delete it', (t) async {
    resize(t, const Size(1200, 880));

    await t.pumpWidget(MyApp(clock: () => date));
    await t.pumpAndSettle();
    Future<void> tap(Finder f) async {
      await t.tap(f);
      await t.pumpAndSettle();
    }

    Future<void> menu(String label) async {
      await tap(find.byIcon(Icons.more_horiz));
      await tap(find.text(label));
    }

    await t.enterText(find.byType(TextField), 'Tea');
    await tap(find.byTooltip('Add a to-do'));
    await tap(find.byType(Checkbox));
    await menu('Edit');
    await t.enterText(find.byType(TextField).last, 'Tea with Pat');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pumpAndSettle();
    await menu('Move to another day');
    await tap(
      find.descendant(of: find.byType(Dialog), matching: find.text('30')),
    );
    expect(find.text('Tea with Pat'), findsNothing);
    expect(find.text('You did it!'), findsNothing);
    await tap(find.text('30'));
    expect(find.text('Tea with Pat'), findsOneWidget);
    expect(find.text('You did it!'), findsOneWidget);
    await menu('Delete');
    await tap(find.widgetWithText(FilledButton, 'Delete'));
    expect(find.text('Tea with Pat'), findsNothing);
    expect(find.text('You did it!'), findsNothing);
  });

  testWidgets('grape pops, settles, celebrates and respects reduced motion', (
    t,
  ) async {
    const key = ValueKey('art');
    Future<void> render(int n, {bool reduced = false, bool complete = false}) =>
        t.pumpWidget(
          MediaQuery(
            data: MediaQueryData(disableAnimations: reduced),
            child: Center(
              child: RepaintBoundary(key: key, child: Bunch(n, complete)),
            ),
          ),
        );
    Future<List<int>> pixels() async {
      final boundary = t.renderObject<RenderRepaintBoundary>(find.byKey(key));
      return (await t.runAsync(() async {
        final image = await boundary.toImage();
        final bytes = await image.toByteData();
        image.dispose();
        return bytes!.buffer.asUint8List();
      }))!;
    }

    await render(0);
    await render(1);
    final start = await pixels();
    await t.pump(const Duration(milliseconds: 140));
    final middle = await pixels();
    await t.pump(const Duration(milliseconds: 180));
    final end = await pixels();
    expect(start, isNot(orderedEquals(middle)));
    expect(middle, isNot(orderedEquals(end)));
    await t.pump(const Duration(milliseconds: 420));
    expect(await pixels(), orderedEquals(end));
    await render(2, complete: true);
    await t.pump(const Duration(milliseconds: 350));
    final sparkling = await pixels();
    await t.pump(const Duration(milliseconds: 400));
    expect(await pixels(), isNot(orderedEquals(sparkling)));
    await render(3, complete: true, reduced: true);
    final still = await pixels();
    await t.pump(const Duration(milliseconds: 200));
    expect(await pixels(), orderedEquals(still));
  });

  testWidgets('draft and history survive locale, tab and layout changes', (
    t,
  ) async {
    addTearDown(t.platformDispatcher.clearLocalesTestValue);

    resize(t, const Size(320, 700));
    await t.pumpWidget(MyApp(clock: () => date));
    await t.pumpAndSettle();
    await t.tap(find.text('30'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextField), 'Coffee');
    await t.tap(find.text('Intentions'));
    await t.pumpAndSettle();
    expect(find.text('Coffee'), findsNothing);
    await t.tap(find.text('Today'));
    await t.pumpAndSettle();
    resize(t, const Size(1024, 768));
    t.platformDispatcher.localesTestValue = [const Locale('ja')];
    await t.pumpAndSettle();
    expect(find.text('今日'), findsOneWidget);
    expect(find.text('Coffee'), findsOneWidget);
    t.testTextInput.hide();
    await t.tap(find.text('31'));
    await t.pumpAndSettle();
    expect(find.text('Coffee'), findsNothing);
  });

  testWidgets('large text stays usable across compact and desktop views', (
    t,
  ) async {
    t.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);

    for (final width in [320, 600, 1024]) {
      resize(t, Size(width.toDouble(), 800));
      await t.pumpWidget(MyApp(clock: () => date));
      await t.pumpAndSettle();
      for (final label in ['Planner', 'Intentions', 'Today']) {
        await t.tap(find.text(label).last);
        await t.pumpAndSettle();
        expect(t.takeException(), isNull);
      }
    }
  });

  testWidgets(
    'sidebar, tablet columns and keyboard focus survive live resizing',
    (t) async {
      resize(t, const Size(1180, 740));
      await t.pumpWidget(MyApp(clock: () => date));
      await t.pumpAndSettle();
      final input = find.byType(TextField);
      await t.enterText(input, 'Walk');
      final edit = t.widget<EditableText>(find.byType(EditableText));
      for (final w in [1024, 1023, 800, 600, 599, 390, 1180]) {
        resize(t, Size(w.toDouble(), 760));
        await t.pumpAndSettle();
        expect(
          find.byType(BottomNavigationBar),
          w >= 1024 ? findsNothing : findsOneWidget,
        );
        expect(
          t.widget<EditableText>(find.byType(EditableText)).focusNode,
          same(edit.focusNode),
        );
        expect(edit.focusNode.hasFocus, isTrue);
        expect(edit.controller.text, 'Walk');
        if (w >= 600) {
          expect(
            t.getRect(find.byType(Bunch)).right,
            lessThan(t.getRect(input).left),
          );
        } else {
          expect(
            t.getRect(find.byType(Bunch)).bottom,
            lessThan(t.getRect(input).top),
          );
        }
      }
      await t.testTextInput.receiveAction(TextInputAction.done);
      await t.pumpAndSettle();
      expect(find.text('Walk'), findsOneWidget);
      expect(edit.controller.text, isEmpty);
      expect(edit.focusNode.hasFocus, isTrue);
      resize(t, const Size(800, 230));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    },
  );
  testWidgets(
    'system language changes use the primary locale and preserve content',
    (t) async {
      addTearDown(t.platformDispatcher.clearLocalesTestValue);
      await t.pumpWidget(MyApp(clock: () => date));
      await t.pumpAndSettle();
      await t.enterText(find.byType(TextField), '산책');
      await t.testTextInput.receiveAction(TextInputAction.done);
      for (final entry
          in {'ja': '今日', 'ko': '오늘', 'en': 'Today', 'de': 'Today'}.entries) {
        t.platformDispatcher.localesTestValue = [
          Locale(entry.key, 'US'),
          const Locale('ja'),
        ];
        await t.pumpAndSettle();
        expect(find.text(entry.value), findsOneWidget);
        expect(find.text('산책'), findsOneWidget);
      }
    },
  );
}
