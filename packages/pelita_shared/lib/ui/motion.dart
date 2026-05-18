import 'dart:async';

import 'package:flutter/material.dart';

class PMotion {
  static const fadeIn = Duration(milliseconds: 250);
  static const stagger = Duration(milliseconds: 80);
  static const count = Duration(milliseconds: 700);
  static const breathe = Duration(milliseconds: 2400);
  static const Curve easeOut = Curves.easeOutQuart;
}

class PFadeInRise extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double rise;
  const PFadeInRise({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = PMotion.fadeIn,
    this.rise = 8,
  });
  @override
  State<PFadeInRise> createState() => _PFadeInRiseState();
}

class _PFadeInRiseState extends State<PFadeInRise>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  Timer? _t;
  bool _started = false;

  void _start() {
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
      return;
    }
    if (widget.delay == Duration.zero) {
      _c.forward();
    } else {
      _t = Timer(widget.delay, () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _start();
  }

  @override
  void dispose() {
    _t?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, child) {
        final t = PMotion.easeOut.transform(_c.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * widget.rise),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

class PBreathe extends StatefulWidget {
  final Widget child;
  final double scaleAmplitude;
  final double opacityFloor;
  final Duration period;
  const PBreathe({
    super.key,
    required this.child,
    this.scaleAmplitude = 0.025,
    this.opacityFloor = 0.92,
    this.period = PMotion.breathe,
  });
  @override
  State<PBreathe> createState() => _PBreatheState();
}

class _PBreatheState extends State<PBreathe>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.period,
  );
  bool _reduced = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce == _reduced && _c.isAnimating) return;
    _reduced = reduce;
    if (reduce) {
      _c.stop();
      _c.value = 0.5;
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, child) {
        final t = Curves.easeInOut.transform(_c.value);
        final scale = 1 + widget.scaleAmplitude * t;
        final opacity = widget.opacityFloor + (1 - widget.opacityFloor) * t;
        return Opacity(
          opacity: opacity,
          child: Transform.scale(scale: scale, child: child),
        );
      },
      child: widget.child,
    );
  }
}

class PCountUp extends StatelessWidget {
  final num to;
  final Duration duration;
  final TextStyle? style;
  final String Function(num value)? format;
  const PCountUp({
    super.key,
    required this.to,
    this.duration = PMotion.count,
    this.style,
    this.format,
  });

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.disableAnimationsOf(context);
    final target = to.toDouble();
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: target),
      duration: reduce ? Duration.zero : duration,
      curve: PMotion.easeOut,
      builder: (_, v, _) {
        final text = format != null
            ? format!(v)
            : (to is int ? v.round().toString() : v.toStringAsFixed(0));
        return Text(text, style: style);
      },
    );
  }
}

class PAnimatedValue extends StatelessWidget {
  final double to;
  final Duration duration;
  final Widget Function(BuildContext context, double value) builder;
  const PAnimatedValue({
    super.key,
    required this.to,
    required this.builder,
    this.duration = const Duration(milliseconds: 800),
  });

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: to),
      duration: reduce ? Duration.zero : duration,
      curve: PMotion.easeOut,
      builder: (ctx, v, _) => builder(ctx, v),
    );
  }
}
