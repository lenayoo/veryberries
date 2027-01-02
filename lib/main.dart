import 'dart:async';
// Keep the Flutter SDK import for compatibility with earlier stable versions.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'l10n/generated/app_localizations.dart';
import 'helpers/storage_helper.dart';
import 'models/todo_item.dart';
import 'bunch.dart';

void main() => runApp(const MyApp());

const berry = Color(0xff9454d1),
    grape = Color(0xff602ba0),
    ink = Color(0xff38234f),
    muted = Color(0xff79678e),
    lilac = Color(0xffe7d8fa),
    border = Color(0xffe5dcef);
const heading = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w800,
  color: ink,
);
const title = TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: ink);
const gap = SizedBox(height: 20);

enum WindowLayout {
  mobile,
  tablet,
  desktop;

  static WindowLayout of(BuildContext context) => switch (MediaQuery.sizeOf(
    context,
  ).width) {
    < 600 => mobile,
    < 1024 => tablet,
    _ => desktop,
  };
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.clock = DateTime.now});
  final DateTime Function() clock;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    onGenerateTitle: (c) => AppLocalizations.of(c)!.appTitle,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    localeListResolutionCallback:
        (locales, supported) => supported.firstWhere(
          (l) => l.languageCode == locales?.firstOrNull?.languageCode,
          orElse: () => const Locale('en'),
        ),
    builder:
        (context, child) => Theme(
          data: ThemeData(
            fontFamily: 'Nunito',
            fontFamilyFallback:
                Localizations.localeOf(context).languageCode == 'ko'
                    ? ['NotoSansKR', 'NotoSansJP']
                    : ['NotoSansJP', 'NotoSansKR'],
            scaffoldBackgroundColor: const Color(0xfffbf8ff),
            colorScheme: ColorScheme.fromSeed(seedColor: berry).copyWith(
              primary: grape,
              onSurface: ink,
              surface: Colors.white,
              outline: muted,
            ),
            dividerColor: border,
            focusColor: lilac,
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: Colors.white,
              hintStyle: const TextStyle(color: muted),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: border),
              ),
            ),
          ),
          child: child!,
        ),
    home: Home(clock),
  );
}

class Home extends StatefulWidget {
  const Home(this.clock, {super.key});
  final DateTime Function() clock;
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with WidgetsBindingObserver {
  final plans = Plans();
  late DateTime today = DateUtils.dateOnly(widget.clock());
  late DateTime day = today;
  late Timer timer;
  // Keep unsent text through tab changes and mobile/desktop layout changes.
  final drafts = <String, String>{};
  // Reparent the active editor when a window crosses a breakpoint. This keeps
  // the selection, keyboard focus and in-progress IME composition together.
  final entryKey = GlobalKey<_EntryState>();
  int tab = 0;
  bool monthly = false, ready = false, failed = false, unsaved = false;
  AppLocalizations get l => AppLocalizations.of(context)!;
  String get locale => l.localeName;
  DateTime get monday => DateUtils.addDaysToDate(day, 1 - day.weekday);
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    timer = Timer.periodic(const Duration(seconds: 15), (_) => refresh());
    load();
  }

  Future<void> load() async {
    try {
      await plans.load();
      if (mounted) setState(() => ready = true);
    } catch (_) {
      if (mounted) setState(() => failed = true);
    }
  }

  void refresh() {
    final now = DateUtils.dateOnly(widget.clock());
    if (now != today) {
      setState(() {
        if (day == today) day = now;
        today = now;
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) refresh();
  }

  @override
  void dispose() {
    timer.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> save([Bucket? b]) async {
    setState(() {});
    final ok = await plans.save(b);
    if (mounted && unsaved == ok) setState(() => unsaved = !ok);
  }

  void select(DateTime d) => setState(() => day = d);
  Future<DateTime?> pick(DateTime initial) {
    var month = initial;
    return showDialog<DateTime>(
      context: context,
      builder:
          (c) => StatefulBuilder(
            builder: (c, update) {
              void shift(int delta) => update(
                () => month = DateTime(month.year, month.month + delta),
              );
              return Dialog(
                insetPadding: const EdgeInsets.all(10),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: SizedBox(
                    width: 380,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                DateFormat.yMMMM(locale).format(month),
                                style: heading,
                              ),
                            ),
                            IconButton(
                              tooltip: l.previous,
                              onPressed: () => shift(-1),
                              icon: const Icon(Icons.chevron_left),
                            ),
                            IconButton(
                              tooltip: l.following,
                              onPressed: () => shift(1),
                              icon: const Icon(Icons.chevron_right),
                            ),
                          ],
                        ),
                        calendar(
                          true,
                          month: month,
                          chosen: initial,
                          onPick: (d) => Navigator.pop(c, d),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: TextButton(
                                onPressed: () => Navigator.pop(c, today),
                                child: Text(l.today),
                              ),
                            ),
                            Flexible(
                              child: TextButton(
                                onPressed: () => Navigator.pop(c),
                                child: Text(
                                  MaterialLocalizations.of(c).cancelButtonLabel,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }

  Future<void> edit(Bucket b, [TodoItem? item]) async {
    final date = day;
    var value = item?.text ?? '';
    final label = item != null ? l.edit : hint(b);
    final result = await showDialog<String>(
      context: context,
      builder: (c) {
        void submit() {
          if (value.trim().isNotEmpty) Navigator.pop(c, value.trim());
        }

        return AlertDialog(
          title: Text(label),
          content: TextFormField(
            initialValue: value,
            autofocus: true,
            onChanged: (s) => value = s,
            onFieldSubmitted: (_) => submit(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c),
              child: Text(MaterialLocalizations.of(c).cancelButtonLabel),
            ),
            FilledButton(
              onPressed: submit,
              child: Text(MaterialLocalizations.of(c).saveButtonLabel),
            ),
          ],
        );
      },
    );
    if (!mounted || result == null) return;
    if (item == null) {
      plans.add(b, date, result);
    } else {
      item.text = result;
    }
    save(b);
  }

  String hint(Bucket b) => [l.addTask, l.addGoal, l.addIntent][b.index];

  Widget row(Bucket b, TodoItem item, [int? index]) {
    final intent = b == Bucket.intentions;
    final checked = !intent && item.isDone;
    void toggle() {
      item.isDone = !item.isDone;
      save(b);
    }

    return Material(
      key: ObjectKey(item),
      color: Colors.transparent,
      child: Row(
        children: [
          if (intent)
            ReorderableDragStartListener(
              index: index!,
              child: Tooltip(
                message: l.reorder,
                child: const SizedBox.square(
                  dimension: 48,
                  child: Icon(Icons.drag_indicator_rounded, color: muted),
                ),
              ),
            )
          else
            Checkbox(
              value: checked,
              semanticLabel: item.text,
              shape: const CircleBorder(),
              activeColor: berry,
              onChanged: (_) => toggle(),
            ),
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: intent ? () => edit(b, item) : toggle,
              child: Container(
                alignment: Alignment.centerLeft,
                constraints: const BoxConstraints(minHeight: 48),
                child: Text(
                  item.text,
                  style: TextStyle(
                    fontSize: 16,
                    color: checked ? muted : ink,
                    decoration: checked ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
            ),
          ),
          PopupMenuButton<int>(
            icon: const Icon(Icons.more_horiz, color: muted),
            itemBuilder:
                (_) => [
                  PopupMenuItem(value: 0, child: Text(l.edit)),
                  if (b == Bucket.daily)
                    PopupMenuItem(value: 1, child: Text(l.move)),
                  PopupMenuItem(value: 2, child: Text(l.remove)),
                ],
            onSelected: (action) async {
              if (action == 0) return edit(b, item);
              if (action == 1) {
                final target = await pick(DateTime.parse(item.date));
                if (!mounted || target == null) return;
                plans.move(item, target);
              } else {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder:
                      (c) => AlertDialog(
                        title: Text(l.remove),
                        scrollable: true,
                        content: Text(item.text),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(c),
                            child: Text(
                              MaterialLocalizations.of(c).cancelButtonLabel,
                            ),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(c, true),
                            child: Text(l.remove),
                          ),
                        ],
                      ),
                );
                if (!mounted || confirmed != true) return;
                plans.delete(b, item);
              }
              save(b);
            },
          ),
        ],
      ),
    );
  }

  Widget list(Bucket b) {
    final items = plans.items(b, day);
    final draftKey = b.period(day);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (b == Bucket.monthly)
          Row(
            children: [
              Expanded(child: Text(l.goals, style: heading)),
              IconButton(
                tooltip: l.addGoal,
                onPressed: () => edit(b),
                icon: const Icon(Icons.add_rounded, color: grape),
              ),
            ],
          )
        else ...[
          Text(
            b == Bucket.daily ? l.tasks : l.intentions,
            style: b == Bucket.daily ? heading : title,
          ),
          const SizedBox(height: 12),
          Entry(
            key: entryKey,
            period: draftKey,
            initial: drafts[draftKey],
            onChanged: (text) => drafts[draftKey] = text,
            hint: hint(b),
            submit: (s) {
              drafts.remove(draftKey);
              plans.add(b, day, s);
              save(b);
            },
          ),
          const SizedBox(height: 8),
        ],
        if (b == Bucket.intentions)
          ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            itemCount: items.length,
            itemBuilder: (_, i) => row(b, items[i], i),
            onReorderItem: (from, to) {
              items.insert(to, items.removeAt(from));
              save(b);
            },
          )
        else
          for (final item in items) row(b, item),
      ],
    );
  }

  Widget bunch(bool wide) {
    final count = plans.completed(day),
        total = plans.items(Bucket.daily, day).length;
    final complete = total > 0 && count == total;
    final art = Bunch(count, complete, key: ValueKey(day));
    final caption = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment:
          wide ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          complete
              ? l.done
              : count == 0
              ? l.fresh
              : count == 1
              ? l.win
              : l.grow,
          style: heading.copyWith(color: grape),
          textAlign: wide ? TextAlign.center : null,
        ),
        if (total > 0)
          Text(
            l.progress(count, total),
            style: const TextStyle(color: muted, fontWeight: FontWeight.w600),
          ),
        if (count > 12)
          TweenAnimationBuilder<double>(
            key: ValueKey(count),
            duration: Duration(
              milliseconds: MediaQuery.disableAnimationsOf(context) ? 0 : 280,
            ),
            tween: Tween(begin: .5, end: 1),
            curve: Curves.easeOutBack,
            builder: (_, v, child) => Transform.scale(scale: v, child: child),
            child: Text(
              '+${count - 12}',
              style: heading.copyWith(color: berry),
            ),
          ),
      ],
    );
    return Semantics(
      liveRegion: true,
      child:
          wide
              ? Column(
                children: [
                  if (WindowLayout.of(context) == WindowLayout.tablet)
                    SizedBox(width: 180, height: 153, child: art)
                  else
                    SizedBox(width: 240, height: 204, child: art),
                  const SizedBox(height: 12),
                  caption,
                  gap,
                ],
              )
              : Row(
                children: [
                  SizedBox(width: 128, height: 109, child: art),
                  Expanded(child: caption),
                ],
              ),
    );
  }

  Widget dot() => Container(
    width: 6,
    height: 6,
    decoration: const BoxDecoration(shape: BoxShape.circle, color: berry),
  );
  Widget calendar(
    bool full, {
    DateTime? month,
    DateTime? chosen,
    ValueChanged<DateTime>? onPick,
  }) {
    final visible = month ?? day;
    final selected = chosen ?? day;
    final first = full ? DateTime(visible.year, visible.month) : monday;
    final offset = first.weekday - 1;
    final length =
        full ? DateUtils.getDaysInMonth(visible.year, visible.month) : 7;
    Widget cell(int i) {
      if (i < 0 || i >= length) return const SizedBox();
      final date = DateUtils.addDaysToDate(first, i);
      final count = plans.completed(date);
      return Semantics(
        selected: date == selected,
        label: DateFormat.yMMMMEEEEd(locale).format(date),
        child: Material(
          color: selected == date ? lilac : Colors.transparent,
          shape: CircleBorder(
            side:
                date == today
                    ? const BorderSide(color: berry, width: 1.5)
                    : BorderSide.none,
          ),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => (onPick ?? select)(date),
            child: Container(
              constraints: const BoxConstraints(minHeight: 48),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${date.day}',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: selected == date ? grape : ink,
                    ),
                  ),
                  count > 0 ? dot() : const SizedBox(height: 6),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final grid = Column(
      children: [
        Row(
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Center(
                  child: Text(
                    DateFormat.E(
                      locale,
                    ).format(DateUtils.addDaysToDate(monday, i)),
                    style: const TextStyle(
                      color: muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ),
        for (int start = -offset; start < length; start += 7)
          Row(
            children: [
              for (int j = 0; j < 7; j++) Expanded(child: cell(start + j)),
            ],
          ),
      ],
    );
    return LayoutBuilder(
      builder: (c, bounds) {
        final width = 280 * MediaQuery.textScalerOf(c).scale(12) / 12;
        if (bounds.maxWidth >= width) return grid;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          controller: null,
          primary: false,
          reverse: day.weekday >= 5,
          child: SizedBox(width: width, child: grid),
        );
      },
    );
  }

  Widget header(bool full) {
    void shift(int delta) => select(
      full
          ? DateTime(day.year, day.month + delta)
          : DateUtils.addDaysToDate(day, 7 * delta),
    );
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () async {
                  final d = await pick(day);
                  if (mounted && d != null) select(d);
                },
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      (full
                              ? DateFormat.yMMMM(locale)
                              : DateFormat.yMMMd(locale))
                          .format(day),
                      style: title,
                    ),
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: l.previous,
              onPressed: () => shift(-1),
              icon: const Icon(Icons.chevron_left),
            ),
            IconButton(
              tooltip: l.following,
              onPressed: () => shift(1),
              icon: const Icon(Icons.chevron_right),
            ),
            if (tab == 1)
              IconButton(
                tooltip: monthly ? l.weekly : l.monthly,
                onPressed: () => setState(() => monthly = !monthly),
                icon: Icon(
                  monthly
                      ? Icons.view_week_outlined
                      : Icons.calendar_month_outlined,
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (tab == 0 ||
            full ||
            WindowLayout.of(context) == WindowLayout.desktop)
          calendar(full),
      ],
    );
  }

  Widget week() => Column(
    children: [
      for (int i = 0; i < 7; i++) group(DateUtils.addDaysToDate(monday, i)),
    ],
  );
  Widget group(DateTime d) {
    final items = plans.items(Bucket.daily, d);
    final n = plans.completed(d);
    return Column(
      key: ValueKey(d),
      children: [
        const Divider(color: border),
        TextButton(
          onPressed:
              () => setState(() {
                day = d;
                tab = 0;
              }),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  DateFormat.MMMEd(locale).format(d),
                  style: heading.copyWith(color: d == today ? grape : ink),
                ),
              ),
              if (items.isNotEmpty) ...[
                Flexible(
                  child: Text(
                    n == items.length ? l.done : l.progress(n, items.length),
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
                SizedBox(
                  width: 56,
                  height: 48,
                  child: Bunch(n, n == items.length),
                ),
                if (n > 12) Text('+${n - 12}'),
              ],
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
        for (final item in plans.items(Bucket.daily, d))
          row(Bucket.daily, item),
      ],
    );
  }

  Widget scroll(List<Widget> children, String id) => SingleChildScrollView(
    key: ValueKey(id),
    primary: false,
    padding: EdgeInsets.symmetric(
      horizontal: MediaQuery.sizeOf(context).width < 376 ? 12 : 20,
      vertical: 24,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    ),
  );
  Widget page(WindowLayout layout, double height) {
    if (tab == 2) return scroll([list(Bucket.intentions)], 'intentions');
    final full = tab == 1 && monthly;
    final top = header(full);
    final tasks = list(Bucket.daily);
    final goals = list(Bucket.monthly);
    // Leave enough height for the editor when a software keyboard opens.
    if (layout == WindowLayout.tablet && tab == 0 && height >= 300) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: top,
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: scroll([bunch(true), goals], 'tabletGoals'),
                ),
                const VerticalDivider(color: border),
                Expanded(flex: 5, child: scroll([tasks], 'tabletTasks$day')),
              ],
            ),
          ),
        ],
      );
    }
    if (layout == WindowLayout.desktop ||
        (layout == WindowLayout.tablet &&
            full &&
            MediaQuery.sizeOf(context).width >= 760)) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: scroll([
              top,
              gap,
              if (tab == 0 || full) bunch(true),
              if (tab == 0) goals,
            ], 'left$tab'),
          ),
          const VerticalDivider(color: border),
          Expanded(
            flex: 4,
            child: scroll([
              tab == 1 && !monthly ? week() : tasks,
            ], 'right$tab$monthly$day'),
          ),
        ],
      );
    }
    return scroll([
      top,
      if (tab == 0) ...[
        bunch(false),
        goals,
        const Divider(color: border, height: 32),
      ],
      if (full) bunch(false),
      if (full) gap,
      tab == 1 && !monthly ? week() : tasks,
    ], 'mobile$tab$monthly');
  }

  @override
  Widget build(BuildContext context) {
    final labels = [l.today, l.planner, l.intentions];
    const icons = [
      Icons.wb_sunny_outlined,
      Icons.calendar_month_outlined,
      Icons.spa_outlined,
    ];
    final layout = WindowLayout.of(context);
    final wide = layout == WindowLayout.desktop;
    void navigate(int i) => setState(() {
      if (i == 0 && tab == 0) day = today;
      tab = i;
    });
    final body =
        !ready
            ? Center(
              child:
                  failed
                      ? TextButton(
                        onPressed: load,
                        child: Text('${l.failed} ${l.retry}'),
                      )
                      : const CircularProgressIndicator(),
            )
            : Align(
              alignment: Alignment.topCenter,

              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth:
                      tab == 2 || (tab == 1 && !monthly && !wide) ? 660 : 1100,
                ),
                child: LayoutBuilder(
                  builder: (_, bounds) => page(layout, bounds.maxHeight),
                ),
              ),
            );
    return Scaffold(
      bottomNavigationBar:
          wide
              ? null
              : BottomNavigationBar(
                elevation: 0,
                backgroundColor: Colors.white,
                selectedItemColor: berry,
                unselectedItemColor: muted,
                currentIndex: tab,
                onTap: navigate,
                items: [
                  for (int i = 0; i < 3; i++)
                    BottomNavigationBarItem(
                      icon: Icon(icons[i]),
                      label: labels[i],
                    ),
                ],
              ),
      body: SafeArea(
        child: Column(
          children: [
            if (unsaved)
              TextButton(
                onPressed: () => save(),
                child: Text('${l.unsaved} ${l.retry}'),
              ),
            Expanded(
              child: Row(
                children: [
                  if (wide)
                    SizedBox(
                      width: 200,
                      child: Material(
                        color: Colors.white,
                        child: ListView(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 32,
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 12,
                                bottom: 28,
                              ),
                              child: Text(
                                l.appTitle,
                                style: title.copyWith(
                                  color: grape,
                                  fontSize: 24,
                                ),
                              ),
                            ),
                            for (int i = 0; i < 3; i++)
                              ListTile(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                selected: i == tab,
                                selectedColor: grape,
                                selectedTileColor: lilac,
                                leading: Icon(icons[i]),
                                title: Text(labels[i]),
                                onTap: () => navigate(i),
                              ),
                          ],
                        ),
                      ),
                    ),
                  Expanded(child: body),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Entry extends StatefulWidget {
  const Entry({
    super.key,
    required this.hint,
    required this.submit,
    required this.initial,
    required this.period,
    required this.onChanged,
  });
  final String period;
  final String? initial;
  final ValueChanged<String> onChanged;
  final String hint;
  final ValueChanged<String> submit;
  @override
  State<Entry> createState() => _EntryState();
}

class _EntryState extends State<Entry> {
  late final controller = TextEditingController(text: widget.initial);

  @override
  void didUpdateWidget(Entry oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.period != oldWidget.period) {
      controller.text = widget.initial ?? '';
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void submit() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    widget.submit(value);
    controller.clear();
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    onChanged: widget.onChanged,
    onEditingComplete:
        WindowLayout.of(context) != WindowLayout.mobile ? () {} : null,
    onSubmitted: (_) => submit(),
    decoration: InputDecoration(
      hintText: widget.hint,
      suffixIcon: IconButton.filled(
        tooltip: widget.hint,
        onPressed: submit,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
      ),
    ),
  );
}
