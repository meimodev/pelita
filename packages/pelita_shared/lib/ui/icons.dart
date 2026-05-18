import 'package:flutter/material.dart';

class _LineIconPainter extends CustomPainter {
  final void Function(Canvas c, Size s, Paint stroke, Paint fill) draw;
  final Color color;
  final double strokeWidth;
  _LineIconPainter(this.draw, this.color, this.strokeWidth);

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..color = color;
    final scale = size.width / 24.0;
    canvas.save();
    canvas.scale(scale, scale);
    draw(canvas, const Size(24, 24), stroke, fill);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LineIconPainter old) =>
      old.color != color || old.strokeWidth != strokeWidth;
}

class PIcon extends StatelessWidget {
  final void Function(Canvas c, Size s, Paint stroke, Paint fill) _draw;
  final double size;
  final Color? color;
  final double strokeWidth;
  // ignore: unused_element_parameter
  const PIcon._(
    this._draw, {
    this.size = 22,
    this.color,
    // ignore: unused_element_parameter
    this.strokeWidth = 1.6,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? DefaultTextStyle.of(context).style.color ?? Colors.black;
    return ExcludeSemantics(
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _LineIconPainter(_draw, c, strokeWidth)),
      ),
    );
  }

  static PIcon home({double size = 22, Color? color}) => PIcon._(
    (c, s, st, fl) {
      final p = Path()
        ..moveTo(3, 11.5)
        ..lineTo(12, 4)
        ..lineTo(21, 11.5)
        ..lineTo(21, 20)
        ..arcToPoint(const Offset(20, 21), radius: const Radius.circular(1))
        ..lineTo(15, 21)
        ..lineTo(15, 15)
        ..lineTo(9, 15)
        ..lineTo(9, 21)
        ..lineTo(4, 21)
        ..arcToPoint(const Offset(3, 20), radius: const Radius.circular(1))
        ..close();
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon plans({double size = 22, Color? color}) => PIcon._(
    (c, s, st, fl) {
      c.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, 5, 16, 16),
          const Radius.circular(2.5),
        ),
        st,
      );
      c.drawLine(const Offset(8, 3), const Offset(8, 7), st);
      c.drawLine(const Offset(16, 3), const Offset(16, 7), st);
      c.drawLine(const Offset(4, 10), const Offset(20, 10), st);
      c.drawLine(const Offset(8.5, 14), const Offset(10.5, 14), st);
      c.drawLine(const Offset(8.5, 17.5), const Offset(13.5, 17.5), st);
      c.drawLine(const Offset(13.5, 14), const Offset(15.5, 14), st);
    },
    size: size,
    color: color,
  );

  static PIcon publish({double size = 22, Color? color}) => PIcon._(
    (c, s, st, fl) {
      final p = Path()
        ..moveTo(4, 19.5)
        ..lineTo(8, 18)
        ..lineTo(19, 7)
        ..relativeCubicTo(0.5, -1.5, -1, -3, -3, -3)
        ..lineTo(5, 15)
        ..lineTo(3.5, 19)
        ..lineTo(4, 19.5)
        ..close();
      c.drawPath(p, st);
      c.drawLine(const Offset(14, 6), const Offset(17, 9), st);
    },
    size: size,
    color: color,
  );

  static PIcon account({double size = 22, Color? color}) => PIcon._(
    (c, s, st, fl) {
      c.drawCircle(const Offset(12, 8.5), 3.5, st);
      final p = Path()
        ..moveTo(5, 20)
        ..relativeCubicTo(1.2, -3.5, 4, -5, 7, -5)
        ..relativeCubicTo(3, 0, 5.8, 1.5, 7, 5);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon search({double size = 20, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.7;
      c.drawCircle(const Offset(11, 11), 6.5, st);
      c.drawLine(const Offset(16, 16), const Offset(20.5, 20.5), st);
    },
    size: size,
    color: color,
  );

  static PIcon bell({double size = 20, Color? color}) => PIcon._(
    (c, s, st, fl) {
      final p = Path()
        ..moveTo(18, 16)
        ..lineTo(18, 11)
        ..relativeCubicTo(0, -3.3, -2.7, -6, -6, -6)
        ..relativeCubicTo(-3.3, 0, -6, 2.7, -6, 6)
        ..lineTo(6, 16)
        ..lineTo(4, 18)
        ..lineTo(20, 18)
        ..lineTo(18, 16);
      c.drawPath(p, st);
      c.drawArc(const Rect.fromLTWH(10, 19.5, 4, 3.5), 0, 3.14159, false, st);
    },
    size: size,
    color: color,
  );

  static PIcon back({double size = 22, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 2;
      final p = Path()
        ..moveTo(15, 5)
        ..lineTo(8, 12)
        ..lineTo(15, 19);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon close({double size = 20, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 2;
      c.drawLine(const Offset(6, 6), const Offset(18, 18), st);
      c.drawLine(const Offset(18, 6), const Offset(6, 18), st);
    },
    size: size,
    color: color,
  );

  static PIcon more({double size = 20, Color? color}) => PIcon._(
    (c, s, st, fl) {
      c.drawCircle(const Offset(5, 12), 1.7, fl);
      c.drawCircle(const Offset(12, 12), 1.7, fl);
      c.drawCircle(const Offset(19, 12), 1.7, fl);
    },
    size: size,
    color: color,
  );

  static PIcon plus({double size = 22, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 2;
      c.drawLine(const Offset(12, 5), const Offset(12, 19), st);
      c.drawLine(const Offset(5, 12), const Offset(19, 12), st);
    },
    size: size,
    color: color,
  );

  static PIcon heart({double size = 20, Color? color}) => PIcon._(
    (c, s, st, fl) {
      final p = Path()
        ..moveTo(12, 20)
        ..relativeCubicTo(0, 0, -7, -4.5, -7, -10)
        ..relativeCubicTo(0, -2.2, 1.8, -4, 4, -4)
        ..relativeCubicTo(1.2, 0, 2.3, 0.5, 3, 1.4)
        ..relativeCubicTo(0.7, -0.9, 1.8, -1.4, 3, -1.4)
        ..relativeCubicTo(2.2, 0, 4, 1.8, 4, 4)
        ..relativeCubicTo(0, 5.5, -7, 10, -7, 10);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon thumb({double size = 20, Color? color}) => PIcon._(
    (c, s, st, fl) {
      c.drawRect(const Rect.fromLTWH(4, 10, 3, 10), st);
      final p = Path()
        ..moveTo(7, 10)
        ..lineTo(11, 3)
        ..relativeCubicTo(1.5, 0, 2.5, 1, 2.5, 2.5)
        ..lineTo(13.5, 9)
        ..lineTo(18.5, 9)
        ..relativeCubicTo(1.2, 0, 2.2, 1.1, 2, 2.3)
        ..lineTo(19, 18.3)
        ..relativeCubicTo(-0.2, 1, -1, 1.7, -2, 1.7)
        ..lineTo(7, 20);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon share({double size = 20, Color? color}) => PIcon._(
    (c, s, st, fl) {
      c.drawLine(const Offset(12, 4), const Offset(12, 16), st);
      c.drawLine(const Offset(12, 4), const Offset(8, 8), st);
      c.drawLine(const Offset(12, 4), const Offset(16, 8), st);
      final p = Path()
        ..moveTo(5, 14)
        ..lineTo(5, 18)
        ..relativeCubicTo(0, 1.1, 0.9, 2, 2, 2)
        ..lineTo(17, 20)
        ..relativeCubicTo(1.1, 0, 2, -0.9, 2, -2)
        ..lineTo(19, 14);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon check({double size = 18, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 2.2;
      final p = Path()
        ..moveTo(5, 12.5)
        ..lineTo(10, 17)
        ..lineTo(19, 7);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon mic({double size = 20, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.7;
      c.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(9, 3, 6, 12),
          const Radius.circular(3),
        ),
        st,
      );
      c.drawArc(const Rect.fromLTWH(5, 4, 14, 14), 0, 3.14159, false, st);
      c.drawLine(const Offset(12, 18), const Offset(12, 21), st);
    },
    size: size,
    color: color,
  );

  static PIcon spark({double size = 14, Color? color}) => PIcon._(
    (c, s, st, fl) {
      final p = Path()
        ..moveTo(12, 3)
        ..relativeLineTo(1.8, 5.4)
        ..lineTo(19, 10)
        ..lineTo(13.8, 11.6)
        ..lineTo(12, 17)
        ..lineTo(10.2, 11.6)
        ..lineTo(5, 10)
        ..lineTo(10.2, 8.4)
        ..close();
      c.drawPath(p, fl);
      c.drawCircle(const Offset(19, 5), 1.5, fl);
      c.drawCircle(const Offset(5, 19), 1.2, fl);
    },
    size: size,
    color: color,
  );

  static PIcon chev({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 2;
      final p = Path()
        ..moveTo(9, 6)
        ..lineTo(15, 12)
        ..lineTo(9, 18);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon chevDown({double size = 14, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 2;
      final p = Path()
        ..moveTo(6, 9)
        ..lineTo(12, 15)
        ..lineTo(18, 9);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon drag({double size = 18, Color? color}) => PIcon._(
    (c, s, st, fl) {
      for (final y in [6.0, 12.0, 18.0]) {
        c.drawCircle(Offset(9, y), 1.5, fl);
        c.drawCircle(Offset(15, y), 1.5, fl);
      }
    },
    size: size,
    color: color,
  );

  static PIcon clock({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      c.drawCircle(const Offset(12, 12), 8, st);
      final p = Path()
        ..moveTo(12, 8)
        ..lineTo(12, 12)
        ..lineTo(14.5, 14.5);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon cal({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      c.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, 6, 16, 14),
          const Radius.circular(2),
        ),
        st,
      );
      c.drawLine(const Offset(8, 3), const Offset(8, 7), st);
      c.drawLine(const Offset(16, 3), const Offset(16, 7), st);
      c.drawLine(const Offset(4, 11), const Offset(20, 11), st);
    },
    size: size,
    color: color,
  );

  static PIcon users({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.5;
      c.drawCircle(const Offset(9, 9), 3.5, st);
      final p = Path()
        ..moveTo(3, 19)
        ..relativeCubicTo(0.8, -3, 3.2, -4.5, 6, -4.5)
        ..relativeCubicTo(2.8, 0, 5.2, 1.5, 6, 4.5);
      c.drawPath(p, st);
      c.drawCircle(const Offset(17, 8), 2.5, st);
      final q = Path()
        ..moveTo(17, 13)
        ..relativeCubicTo(2, 0, 3.6, 1.2, 4.2, 3);
      c.drawPath(q, st);
    },
    size: size,
    color: color,
  );

  static PIcon flame({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      final p = Path()
        ..moveTo(12, 3)
        ..relativeCubicTo(1, 4, 5, 5, 5, 10)
        ..relativeCubicTo(0, 2.8, -2.2, 5, -5, 5)
        ..relativeCubicTo(-2.8, 0, -5, -2.2, -5, -5)
        ..relativeCubicTo(0, -3, 1.5, -4, 2, -6)
        ..relativeCubicTo(1, 1, 1.5, 1.5, 2, 2)
        ..relativeCubicTo(0, -2, 0, -4, 1, -6)
        ..close();
      c.drawPath(p, fl);
    },
    size: size,
    color: color,
  );

  static PIcon globe({double size = 18, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.5;
      c.drawCircle(const Offset(12, 12), 8, st);
      c.drawLine(const Offset(4, 12), const Offset(20, 12), st);
      final p = Path()
        ..moveTo(12, 4)
        ..relativeCubicTo(2.5, 3, 2.5, 13, 0, 16)
        ..moveTo(12, 4)
        ..relativeCubicTo(-2.5, 3, -2.5, 13, 0, 16);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon settings({double size = 18, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.5;
      c.drawCircle(const Offset(12, 12), 3, st);
      c.drawCircle(const Offset(12, 12), 7.5, st);
    },
    size: size,
    color: color,
  );

  static PIcon doc({double size = 18, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.5;
      final p = Path()
        ..moveTo(6, 3)
        ..lineTo(14, 3)
        ..lineTo(18, 7)
        ..lineTo(18, 21)
        ..lineTo(6, 21)
        ..close();
      c.drawPath(p, st);
      c.drawLine(const Offset(14, 3), const Offset(14, 7), st);
      c.drawLine(const Offset(14, 7), const Offset(18, 7), st);
      c.drawLine(const Offset(9, 12), const Offset(15, 12), st);
      c.drawLine(const Offset(9, 16), const Offset(15, 16), st);
    },
    size: size,
    color: color,
  );

  static PIcon game({double size = 18, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.5;
      c.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 8, 18, 11),
          const Radius.circular(3.5),
        ),
        st,
      );
      c.drawLine(const Offset(6, 13), const Offset(10, 13), st);
      c.drawLine(const Offset(8, 11), const Offset(8, 15), st);
      c.drawCircle(const Offset(16.5, 13), 1.4, st);
    },
    size: size,
    color: color,
  );

  static PIcon note({double size = 18, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.5;
      final p = Path()
        ..moveTo(9, 18)
        ..lineTo(9, 5)
        ..lineTo(20, 3)
        ..lineTo(20, 16);
      c.drawPath(p, st);
      c.drawCircle(const Offset(7, 18), 2.2, st);
      c.drawCircle(const Offset(18, 16), 2.2, st);
    },
    size: size,
    color: color,
  );

  static PIcon flag({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.5;
      c.drawLine(const Offset(5, 3), const Offset(5, 21), st);
      final p = Path()
        ..moveTo(5, 5)
        ..lineTo(18, 5)
        ..lineTo(15, 9.5)
        ..lineTo(18, 14)
        ..lineTo(5, 14);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon refresh({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.7;
      final p = Path()
        ..moveTo(4, 9)
        ..relativeCubicTo(2, -4, 8, -6, 14, -2)
        ..moveTo(20, 4)
        ..lineTo(20, 9)
        ..lineTo(15, 9)
        ..moveTo(20, 15)
        ..relativeCubicTo(-2, 4, -8, 6, -14, 2)
        ..moveTo(4, 20)
        ..lineTo(4, 15)
        ..lineTo(9, 15);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon swap({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.7;
      final p = Path()
        ..moveTo(7, 5)
        ..lineTo(4, 8)
        ..lineTo(7, 11)
        ..moveTo(4, 8)
        ..lineTo(16, 8)
        ..moveTo(17, 13)
        ..lineTo(20, 16)
        ..lineTo(17, 19)
        ..moveTo(20, 16)
        ..lineTo(8, 16);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon trash({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      c.drawLine(const Offset(5, 7), const Offset(19, 7), st);
      c.drawLine(const Offset(9, 7), const Offset(9, 4), st);
      c.drawLine(const Offset(9, 4), const Offset(15, 4), st);
      c.drawLine(const Offset(15, 4), const Offset(15, 7), st);
      c.drawLine(const Offset(7, 7), const Offset(8, 20), st);
      c.drawLine(const Offset(8, 20), const Offset(16, 20), st);
      c.drawLine(const Offset(16, 20), const Offset(17, 7), st);
    },
    size: size,
    color: color,
  );

  static PIcon link({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      final p = Path()
        ..moveTo(10, 14)
        ..lineTo(14, 10)
        ..moveTo(9, 7)
        ..lineTo(10, 6)
        ..relativeCubicTo(1.5, -1.5, 4, -1.5, 6, 0)
        ..relativeCubicTo(1.5, 1.5, 1.5, 4, 0, 6)
        ..lineTo(15, 13)
        ..moveTo(15, 17)
        ..lineTo(14, 18)
        ..relativeCubicTo(-1.5, 1.5, -4, 1.5, -6, 0)
        ..relativeCubicTo(-1.5, -1.5, -1.5, -4, 0, -6)
        ..lineTo(9, 11);
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon filter({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      st.strokeWidth = 1.5;
      final p = Path()
        ..moveTo(3, 5)
        ..lineTo(21, 5)
        ..lineTo(14, 14)
        ..lineTo(14, 20)
        ..lineTo(10, 18)
        ..lineTo(10, 14)
        ..close();
      c.drawPath(p, st);
    },
    size: size,
    color: color,
  );

  static PIcon warn({double size = 20, Color? color}) => PIcon._(
    (c, s, st, fl) {
      final p = Path()
        ..moveTo(12, 3)
        ..lineTo(22, 20)
        ..lineTo(2, 20)
        ..close();
      c.drawPath(p, st);
      st.strokeWidth = 1.8;
      c.drawLine(const Offset(12, 10), const Offset(12, 14), st);
      c.drawCircle(const Offset(12, 17.5), 0.6, fl);
    },
    size: size,
    color: color,
  );

  static PIcon wifi({double size = 16, Color? color}) => PIcon._(
    (c, s, st, fl) {
      c.drawArc(const Rect.fromLTWH(2, 4, 20, 10), 3.14159, 3.14159, false, st);
      c.drawArc(
        const Rect.fromLTWH(5.5, 8, 13, 10),
        3.14159,
        3.14159,
        false,
        st,
      );
      c.drawArc(const Rect.fromLTWH(9, 13, 6, 8), 3.14159, 3.14159, false, st);
      c.drawCircle(const Offset(12, 20), 1.2, fl);
    },
    size: size,
    color: color,
  );
}

class PelitaMark extends StatelessWidget {
  final double size;
  final Color color;
  final String? semanticLabel;
  const PelitaMark({
    super.key,
    this.size = 28,
    this.color = const Color(0xFFE8A53D),
    this.semanticLabel,
  });
  @override
  Widget build(BuildContext context) {
    final paint = SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _MarkPainter(color)),
    );
    if (semanticLabel == null) {
      return ExcludeSemantics(child: paint);
    }
    return Semantics(image: true, label: semanticLabel, child: paint);
  }
}

class _MarkPainter extends CustomPainter {
  final Color color;
  _MarkPainter(this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 32.0;
    canvas.scale(scale, scale);
    final fill = Paint()..color = color;
    final p = Path()
      ..moveTo(16, 4)
      ..relativeCubicTo(1.5, 4.5, 6, 6.5, 6, 12)
      ..relativeCubicTo(0, 3.3, -2.7, 6, -6, 6)
      ..relativeCubicTo(-3.3, 0, -6, -2.7, -6, -6)
      ..relativeCubicTo(0, -3, 1.5, -4, 2.5, -6.5)
      ..relativeCubicTo(1, 1, 1.5, 1.5, 2, 2.5)
      ..relativeCubicTo(0, -2.5, 0, -5, 1.5, -8)
      ..close();
    canvas.drawPath(p, fill);
    final base = Paint()
      ..color = const Color(0x8C1A2238)
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(11, 24), const Offset(21, 24), base);
    canvas.drawLine(const Offset(12, 26.5), const Offset(20, 26.5), base);
  }

  @override
  bool shouldRepaint(covariant _MarkPainter old) => old.color != color;
}
