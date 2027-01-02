import 'dart:math' as math;
// Keep the Flutter SDK import for compatibility with earlier stable versions.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class Bunch extends StatefulWidget {
  const Bunch(this.count, this.complete, {super.key});
  final int count;
  final bool complete;
  @override
  State<Bunch> createState() => _BunchState();
}

class _BunchState extends State<Bunch> with SingleTickerProviderStateMixin {
  late final animation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 720),
    value: 1,
  );
  bool growing = false;
  @override
  void didUpdateWidget(Bunch old) {
    super.didUpdateWidget(old);
    if (old.count == widget.count && old.complete == widget.complete) return;
    growing = widget.count > old.count;
    if (growing || widget.complete && !old.complete) {
      animation.forward(from: 0);
    } else if (widget.count != old.count) {
      animation.value = 1;
    }
  }

  @override
  void dispose() {
    animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: animation,
    builder:
        (_, child) => CustomPaint(
          size: const Size(160, 136),
          painter: _Grapes(
            widget.count,
            widget.complete,
            MediaQuery.disableAnimationsOf(context) ? 1 : animation.value,
            growing,
          ),
        ),
  );
}

class _Grapes extends CustomPainter {
  _Grapes(this.n, this.complete, this.t, this.growing);
  final int n;
  final bool complete, growing;
  final double t;
  static const spots = [
    Offset(78, 46),
    Offset(48, 48),
    Offset(108, 47),
    Offset(63, 71),
    Offset(94, 72),
    Offset(79, 96),
    Offset(33, 73),
    Offset(124, 71),
    Offset(49, 96),
    Offset(109, 95),
    Offset(64, 119),
    Offset(94, 118),
  ];
  @override
  void paint(Canvas c, Size size) {
    c.scale(size.width / 160, size.height / 136);
    final count = math.min(n, 12);
    final pop = Curves.easeOutBack.transform(math.min(1.0, t * 2.4));
    // Ease the whole stem into place as the bunch grows a new row.
    double lift(int berries) => switch (berries) {
      0 => 32,
      <= 3 => 22,
      <= 5 => 12,
      <= 10 => 5,
      _ => 0,
    };
    final dy = lift(count);
    c.translate(
      0,
      growing && n <= 12 ? dy + (lift(count - 1) - dy) * (1 - pop) : dy,
    );
    final pen =
        Paint()
          ..shader = const LinearGradient(
            colors: [Color(0xff547327), Color(0xffa1c943), Color(0xff60862c)],
          ).createShader(const Rect.fromLTWH(66, 0, 16, 40))
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke
          ..strokeWidth = 8;
    c.drawPath(
      Path()
        ..moveTo(74, 7)
        ..quadraticBezierTo(64, 24, 80, 42)
        ..moveTo(74, 29)
        ..quadraticBezierTo(91, 19, 98, 22),
      pen,
    );
    pen
      ..style = PaintingStyle.fill
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xffb8d967), Color(0xff83ac46), Color(0xff44691d)],
      ).createShader(const Rect.fromLTWH(83, 1, 49, 30));
    c.drawPath(
      Path()
        ..moveTo(85, 25)
        ..quadraticBezierTo(94, -10, 134, 9)
        ..quadraticBezierTo(113, 39, 85, 25),
      pen,
    );
    pen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..shader = null
      ..color = const Color(0x88497121);
    c.drawPath(
      Path()
        ..moveTo(85, 25)
        ..quadraticBezierTo(101, 13, 121, 11)
        ..moveTo(100, 17)
        ..lineTo(102, 10)
        ..moveTo(106, 15)
        ..lineTo(114, 19),
      pen,
    );
    if (n == 0) {
      pen
        ..color = const Color(0xffdac4f2)
        ..strokeWidth = 2;
      for (final point in spots.take(3)) {
        c.drawCircle(point.translate(0, 6), 12, pen);
      }
    }
    for (int i = 0; i < count; i++) {
      final point = spots[i];
      c.save();
      c.translate(point.dx, point.dy);
      if (i == count - 1 && growing && n <= 12) c.scale(.1 + .9 * pop);
      const r = 17.0;
      c.drawCircle(
        const Offset(0, 1.6),
        r,
        Paint()
          ..color = const Color(0x45602ba0)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
      );
      final paint =
          Paint()
            ..shader = RadialGradient(
              center: const Alignment(-.38, -.52),
              radius: .8,
              colors: [
                i.isEven ? const Color(0xffdbacff) : const Color(0xffc599ff),
                const Color(0xff8642c9),
                const Color(0xff602ba0),
                const Color(0xff321063),
              ],
              stops: const [0, .46, .81, 1],
            ).createShader(const Rect.fromLTWH(-r, -r, 34, 34));
      c.drawCircle(Offset.zero, r, paint);
      c.drawOval(
        const Rect.fromLTWH(-9, -10, 7, 5),
        Paint()..color = Colors.white38,
      );
      c.restore();
    }
    if (complete && t < 1) {
      for (final p in [
        const Offset(24, 32),
        const Offset(136, 44),
        const Offset(124, 94),
      ]) {
        c.save();
        c.translate(p.dx, p.dy - 16 * t);
        c.scale(math.sin(t * math.pi));
        c.drawPath(
          Path()
            ..moveTo(0, -11)
            ..quadraticBezierTo(1, -1, 8, 0)
            ..quadraticBezierTo(1, 1, 0, 11)
            ..quadraticBezierTo(-1, 1, -8, 0)
            ..quadraticBezierTo(-1, -1, 0, -11),
          Paint()..color = const Color(0xff8642c9),
        );
        c.restore();
      }
    }
  }

  @override
  bool shouldRepaint(_Grapes old) =>
      n != old.n ||
      complete != old.complete ||
      t != old.t ||
      growing != old.growing;
}
