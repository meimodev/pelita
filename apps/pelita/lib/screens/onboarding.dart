import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../state/app_providers.dart';
import '../ui/primitives.dart';

class ScreenOnboarding extends StatefulWidget {
  const ScreenOnboarding({super.key});
  @override
  State<ScreenOnboarding> createState() => _ScreenOnboardingState();
}

class _ScreenOnboardingState extends State<ScreenOnboarding> {
  final _controller = PageController();
  int _idx = 0;
  static const _total = 3;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPrimary() {
    if (_idx < _total - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutQuart,
      );
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final primary = _idx == _total - 1
        ? l.onboardGetStarted
        : l.onboardContinue;
    final secondary = _idx == _total - 1 ? l.onboardSignInLater : null;
    return PFrame(
      child: Column(
        children: [
          PFadeInRise(
            duration: const Duration(milliseconds: 320),
            rise: 4,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
              child: Row(
                children: [
                  const PelitaMark(size: 22),
                  const SizedBox(width: 8),
                  Text(
                    l.appTitle,
                    style: PType.serif(size: 17, weight: FontWeight.w500),
                  ),
                  const Spacer(),
                  PBtn(
                    label: l.onboardSkip,
                    kind: PBtnKind.ghost,
                    small: true,
                    onPressed: () => context.go('/home'),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (i) => setState(() => _idx = i),
              children: [
                _OnboardPage1(active: _idx == 0),
                _OnboardPage2(active: _idx == 1),
                _OnboardPage3(active: _idx == 2),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 0, 28, 36),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_total, (i) {
                    final active = i == _idx;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 320),
                      curve: Curves.easeOutQuart,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: active ? 22 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: active ? PColors.flame : PColors.borderStrong,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 20),
                _PrimaryPulse(
                  active: _idx == _total - 1,
                  child: PBtn(label: primary, block: true, onPressed: _onPrimary),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutQuart,
                  alignment: Alignment.topCenter,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    switchInCurve: Curves.easeOutQuart,
                    switchOutCurve: Curves.easeOutQuart,
                    transitionBuilder: (child, anim) {
                      final fade = FadeTransition(opacity: anim, child: child);
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.3),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutQuart)),
                        child: fade,
                      );
                    },
                    child: secondary == null
                        ? const SizedBox(height: 0)
                        : Padding(
                            key: const ValueKey('secondary'),
                            padding: const EdgeInsets.only(top: 12),
                            child: Text(
                              secondary,
                              style: PType.sans(size: 13, color: PColors.mute),
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Subtle flame-shadow pulse on the primary button when it becomes the
// "Get started" CTA on the final page. Invites tap without urgency.
class _PrimaryPulse extends StatefulWidget {
  final bool active;
  final Widget child;
  const _PrimaryPulse({required this.active, required this.child});
  @override
  State<_PrimaryPulse> createState() => _PrimaryPulseState();
}

class _PrimaryPulseState extends State<_PrimaryPulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _PrimaryPulse old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (!widget.active || reduce) {
      _c.stop();
      _c.value = 0;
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
        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(PRadii.pill),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE8A53D).withValues(alpha: 0.28 * t),
                blurRadius: 22 + 10 * t,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

// Helper: stagger a child within a [0..1] animation slice, fading + rising.
class _Stagger extends StatelessWidget {
  final Animation<double> animation;
  final double start;
  final double end;
  final double rise;
  final Widget child;
  const _Stagger({
    required this.animation,
    required this.start,
    required this.end,
    this.rise = 10,
    required this.child,
  });
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (_, c) {
        final raw = ((animation.value - start) / (end - start)).clamp(0.0, 1.0);
        final t = PMotion.easeOut.transform(raw);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * rise),
            child: c,
          ),
        );
      },
      child: child,
    );
  }
}

// Mixin: page intro controller that plays once when `active` first becomes true.
mixin _PageIntro<T extends StatefulWidget> on State<T>
    implements TickerProvider {
  late final AnimationController introCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  bool _played = false;

  bool get isActive;

  void maybePlay() {
    if (_played || !isActive) return;
    _played = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      introCtrl.value = 1;
    } else {
      introCtrl.forward();
    }
  }

  @override
  void dispose() {
    introCtrl.dispose();
    super.dispose();
  }
}

class _OnboardPageBody extends StatelessWidget {
  final Widget child;
  const _OnboardPageBody({required this.child});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 24),
      child: Center(child: child),
    );
  }
}

class _OnboardArt extends StatelessWidget {
  final Widget child;
  final String hint;
  final Animation<double>? hintAnim;
  const _OnboardArt({required this.child, required this.hint, this.hintAnim});
  @override
  Widget build(BuildContext context) {
    final hintW = Text(hint.toUpperCase(), style: PType.eyebrow());
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                PColors.flameWash,
                PColors.creamWarm.withValues(alpha: 0),
              ],
              stops: const [0.4, 1.0],
            ),
          ),
          alignment: Alignment.center,
          child: child,
        ),
        const SizedBox(height: 12),
        if (hintAnim != null)
          _Stagger(animation: hintAnim!, start: 0.4, end: 0.85, child: hintW)
        else
          hintW,
      ],
    );
  }
}

// Page 1 — the lamp lights up. Hero brand moment: PelitaMark scales/fades in
// with a flame-glow halo, then settles into a gentle breathe.
class _OnboardPage1 extends StatefulWidget {
  final bool active;
  const _OnboardPage1({required this.active});
  @override
  State<_OnboardPage1> createState() => _OnboardPage1State();
}

class _OnboardPage1State extends State<_OnboardPage1>
    with SingleTickerProviderStateMixin, _PageIntro<_OnboardPage1> {
  @override
  bool get isActive => widget.active;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    maybePlay();
  }

  @override
  void didUpdateWidget(covariant _OnboardPage1 old) {
    super.didUpdateWidget(old);
    maybePlay();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _OnboardPageBody(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Stagger(
            animation: introCtrl,
            start: 0,
            end: 0.6,
            rise: 14,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 240,
                  height: 240,
                  child: RepaintBoundary(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _AuroraRing(active: widget.active, size: 240),
                        Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                PColors.flameWash,
                                PColors.creamWarm.withValues(alpha: 0),
                              ],
                              stops: const [0.4, 1.0],
                            ),
                          ),
                        ),
                        for (var i = 0; i < 6; i++)
                          _LampEmber(
                            active: widget.active,
                            radius: 92.0 + (i % 3) * 8.0,
                            period: Duration(milliseconds: 11000 + i * 1700),
                            phase: i * (math.pi / 3),
                            dotSize: 3.5 + (i % 2) * 1.5,
                          ),
                        _LampSway(
                          active: widget.active,
                          child: _LampLight(intro: introCtrl),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _Stagger(
                  animation: introCtrl,
                  start: 0.4,
                  end: 0.85,
                  child: Text(
                    l.onboard1Hint.toUpperCase(),
                    style: PType.eyebrow(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 44),
          _Stagger(
            animation: introCtrl,
            start: 0.25,
            end: 0.8,
            child: Text(
              l.onboard1Title,
              textAlign: TextAlign.center,
              style: PType.serif(
                size: 32,
                weight: FontWeight.w500,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 14),
          _Stagger(
            animation: introCtrl,
            start: 0.4,
            end: 0.95,
            child: Text(
              l.onboard1Sub,
              textAlign: TextAlign.center,
              style: PType.sans(size: 15, color: PColors.mute, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

// Lamp halo + mark. During the intro the mark scales in and a flame-glow halo
// blooms behind it; once the intro completes, the mark begins to breathe.
class _LampLight extends StatelessWidget {
  final Animation<double> intro;
  const _LampLight({required this.intro});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: intro,
      builder: (_, _) {
        final t = Curves.easeOutQuart.transform(intro.value.clamp(0.0, 1.0));
        final glow = t;
        final scale = 0.86 + 0.14 * t;
        final settled = intro.status == AnimationStatus.completed ||
            intro.value >= 0.999;
        Widget mark = Transform.scale(
          scale: scale,
          child: const PelitaMark(size: 92),
        );
        if (settled) {
          mark = const PBreathe(
            scaleAmplitude: 0.03,
            opacityFloor: 0.94,
            child: PelitaMark(size: 92),
          );
        }
        return SizedBox(
          width: 140,
          height: 140,
          child: Stack(
            alignment: Alignment.center,
            children: [
              IgnorePointer(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFE8A53D)
                            .withValues(alpha: 0.42 * glow),
                        blurRadius: 38,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),
              if (settled)
                const _HaloBreathe()
              else
                const SizedBox.shrink(),
              mark,
            ],
          ),
        );
      },
    );
  }
}

// Soft breathing halo synced with the lamp. A second, slower pulse layered
// behind the mark to suggest flame.
class _HaloBreathe extends StatefulWidget {
  const _HaloBreathe();
  @override
  State<_HaloBreathe> createState() => _HaloBreatheState();
}

class _HaloBreatheState extends State<_HaloBreathe>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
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
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, _) {
          final t = Curves.easeInOut.transform(_c.value);
          return Container(
            width: 120 + 8 * t,
            height: 120 + 8 * t,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE8A53D)
                      .withValues(alpha: 0.18 + 0.14 * t),
                  blurRadius: 30 + 12 * t,
                  spreadRadius: 2,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _OnboardPage2 extends StatefulWidget {
  final bool active;
  const _OnboardPage2({required this.active});
  @override
  State<_OnboardPage2> createState() => _OnboardPage2State();
}

class _OnboardPage2State extends State<_OnboardPage2>
    with SingleTickerProviderStateMixin, _PageIntro<_OnboardPage2> {
  @override
  bool get isActive => widget.active;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    maybePlay();
  }

  @override
  void didUpdateWidget(covariant _OnboardPage2 old) {
    super.didUpdateWidget(old);
    maybePlay();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final rows = [
      (l.onboard2RowWelcome, '5m'),
      (l.onboard2RowWorship, '12m'),
      (l.onboard2RowSermon, '15m'),
      (l.onboard2RowResponse, '8m'),
      (l.onboard2RowClosing, '5m'),
    ];
    return _OnboardPageBody(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Stagger(
            animation: introCtrl,
            start: 0,
            end: 0.5,
            rise: 14,
            child: _OnboardArt(
              hint: l.onboard2Hint,
              hintAnim: introCtrl,
              child: _FloatBob(
                active: widget.active,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 130,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: PColors.creamWarm,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: PColors.borderStrong),
                        boxShadow: PShadows.md,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (var i = 0; i < rows.length; i++)
                            _Stagger(
                              animation: introCtrl,
                              // Rows stagger after card itself appears.
                              start: 0.18 + i * 0.08,
                              end: 0.55 + i * 0.08,
                              rise: 6,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 5),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        rows[i].$1,
                                        style: PType.sans(size: 9),
                                      ),
                                    ),
                                    Text(
                                      rows[i].$2,
                                      style: PType.sans(
                                        size: 9,
                                        color: PColors.mute,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 4,
                      top: 10,
                      bottom: 10,
                      width: 2,
                      child: _NowLine(
                        active: widget.active,
                        rowCount: rows.length,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 56),
          _Stagger(
            animation: introCtrl,
            start: 0.55,
            end: 0.9,
            child: Text(
              l.onboard2Title,
              textAlign: TextAlign.center,
              style: PType.serif(
                size: 32,
                weight: FontWeight.w500,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 14),
          _Stagger(
            animation: introCtrl,
            start: 0.65,
            end: 1.0,
            child: Text(
              l.onboard2Sub,
              textAlign: TextAlign.center,
              style: PType.sans(size: 15, color: PColors.mute, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardPage3 extends StatefulWidget {
  final bool active;
  const _OnboardPage3({required this.active});
  @override
  State<_OnboardPage3> createState() => _OnboardPage3State();
}

class _OnboardPage3State extends State<_OnboardPage3>
    with SingleTickerProviderStateMixin, _PageIntro<_OnboardPage3> {
  @override
  bool get isActive => widget.active;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    maybePlay();
  }

  @override
  void didUpdateWidget(covariant _OnboardPage3 old) {
    super.didUpdateWidget(old);
    maybePlay();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _OnboardPageBody(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Stagger(
            animation: introCtrl,
            start: 0,
            end: 0.5,
            rise: 14,
            child: _OnboardArt(
              hint: l.onboard3Hint,
              hintAnim: introCtrl,
              child: _FloatBob(
                active: widget.active,
                amplitude: 3.5,
                period: const Duration(milliseconds: 5200),
                child: Container(
                width: 156,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: PColors.creamWarm,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: PColors.borderStrong),
                  boxShadow: PShadows.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Stagger(
                      animation: introCtrl,
                      start: 0.2,
                      end: 0.55,
                      rise: 4,
                      child: Row(
                        children: [
                          Container(
                            width: 18,
                            height: 18,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: PColors.night,
                            ),
                            child: Center(
                              child: _SparkSpin(
                                active: widget.active,
                                child: PIcon.spark(
                                  size: 10,
                                  color: PColors.flame,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            l.onboard3Suggests,
                            style: PType.mono(
                              size: 8,
                              color: PColors.flameDeep,
                              letterSpacing: 0.12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    _Stagger(
                      animation: introCtrl,
                      start: 0.3,
                      end: 0.7,
                      rise: 4,
                      child: _QuoteShimmer(
                        active: widget.active,
                        child: Text(
                          '"${l.onboard3Quote}"',
                          style: PType.serif(
                            size: 10,
                            height: 1.5,
                            fontStyle: FontStyle.italic,
                            color: PColors.ink2,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _Stagger(
                      animation: introCtrl,
                      start: 0.45,
                      end: 0.85,
                      rise: 4,
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 18,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: PColors.night,
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: Text(
                                l.onboard3Edit,
                                style: PType.sans(
                                  size: 8,
                                  weight: FontWeight.w600,
                                  color: PColors.cream,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Container(
                              height: 18,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(9),
                                border: Border.all(color: PColors.borderStrong),
                              ),
                              child: Text(
                                l.onboard3Regen,
                                style: PType.sans(
                                  size: 8,
                                  weight: FontWeight.w600,
                                  color: PColors.ink2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              ),
            ),
          ),
          const SizedBox(height: 56),
          _Stagger(
            animation: introCtrl,
            start: 0.6,
            end: 0.92,
            child: Text(
              l.onboard3Title,
              textAlign: TextAlign.center,
              style: PType.serif(
                size: 32,
                weight: FontWeight.w500,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 14),
          _Stagger(
            animation: introCtrl,
            start: 0.7,
            end: 1.0,
            child: Text(
              l.onboard3Sub,
              textAlign: TextAlign.center,
              style: PType.sans(size: 15, color: PColors.mute, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class SignInSheet extends ConsumerStatefulWidget {
  const SignInSheet({super.key});
  @override
  ConsumerState<SignInSheet> createState() => _SignInSheetState();
}

class _SignInSheetState extends ConsumerState<SignInSheet> {
  bool _busy = false;

  Future<void> _signIn() async {
    if (_busy) return;
    setState(() => _busy = true);
    final nav = Navigator.of(context);
    await mockSignIn(ref);
    if (!mounted) return;
    setState(() => _busy = false);
    nav.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 0, 28, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          PFadeInRise(
            rise: 10,
            child: Text(
              l.signInToContinue,
              style: PType.serif(size: 28, weight: FontWeight.w500, height: 1.1),
            ),
          ),
          const SizedBox(height: 8),
          PFadeInRise(
            delay: const Duration(milliseconds: 70),
            rise: 8,
            child: Text(
              l.signInBenefits,
              style: PType.sans(size: 14, color: PColors.mute, height: 1.5),
            ),
          ),
          const SizedBox(height: 28),
          PFadeInRise(
            delay: const Duration(milliseconds: 160),
            rise: 10,
            child: PBtn(
              label: _busy ? l.signingIn : l.continueWithApple,
              kind: PBtnKind.night,
              block: true,
              height: 52,
              icon: _busy
                  ? const _MiniSpinner(color: PColors.cream)
                  : const _AppleLogo(),
              onPressed: _busy ? null : _signIn,
            ),
          ),
          const SizedBox(height: 10),
          PFadeInRise(
            delay: const Duration(milliseconds: 220),
            rise: 10,
            child: PBtn(
              label: _busy ? l.signingIn : l.continueWithGoogle,
              kind: PBtnKind.secondary,
              block: true,
              height: 52,
              icon: _busy
                  ? const _MiniSpinner(color: PColors.ink)
                  : const _GoogleLogo(),
              onPressed: _busy ? null : _signIn,
            ),
          ),
          const SizedBox(height: 18),
          PFadeInRise(
            delay: const Duration(milliseconds: 320),
            rise: 6,
            child: Center(
              child: Text(
                l.signInTerms,
                textAlign: TextAlign.center,
                style: PType.sans(size: 12, color: PColors.mute, height: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniSpinner extends StatelessWidget {
  final Color color;
  const _MiniSpinner({required this.color});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 16,
      height: 16,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}

class _AppleLogo extends StatelessWidget {
  const _AppleLogo();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 18,
      height: 18,
      child: CustomPaint(painter: _AppleLogoPainter()),
    );
  }
}

class _AppleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = PColors.cream;
    final scale = size.width / 24;
    canvas.scale(scale);
    final p = Path()
      ..moveTo(17.05, 20.28)
      ..relativeCubicTo(-0.98, 0.95, -2.05, 0.8, -3.08, 0.35)
      ..relativeCubicTo(-1.09, -0.46, -2.09, -0.48, -3.24, 0)
      ..relativeCubicTo(-1.44, 0.62, -2.2, 0.44, -3.06, -0.35)
      ..relativeCubicTo(-4.88, -5.03, -4.16, -12.69, 1.38, -12.97)
      ..relativeCubicTo(1.35, 0.07, 2.29, 0.74, 3.08, 0.8)
      ..relativeCubicTo(1.18, -0.24, 2.31, -0.93, 3.57, -0.84)
      ..relativeCubicTo(1.51, 0.12, 2.65, 0.72, 3.4, 1.8)
      ..relativeCubicTo(-3.12, 1.87, -2.38, 5.98, 0.48, 7.13)
      ..relativeCubicTo(-0.57, 1.5, -1.31, 2.99, -2.53, 4.09)
      ..close()
      ..moveTo(12.03, 7.25)
      ..relativeCubicTo(-0.15, -2.23, 1.66, -4.07, 3.74, -4.25)
      ..relativeCubicTo(0.29, 2.58, -2.34, 4.5, -3.74, 4.25)
      ..close();
    canvas.drawPath(p, fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _GoogleLogo extends StatelessWidget {
  const _GoogleLogo();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 18,
      height: 18,
      child: CustomPaint(painter: _GoogleLogoPainter()),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24;
    canvas.scale(scale);
    final paths = [
      (
        Path()
          ..moveTo(22.5, 12.2)
          ..relativeCubicTo(0, -0.7, -0.1, -1.4, -0.2, -2)
          ..lineTo(12, 10.2)
          ..lineTo(12, 14)
          ..lineTo(17.9, 14)
          ..relativeCubicTo(-0.3, 1.4, -1, 2.5, -2.2, 3.2)
          ..lineTo(15.7, 19.9)
          ..lineTo(19.3, 19.9)
          ..relativeCubicTo(2.1, -1.9, 3.2, -4.8, 3.2, -7.7)
          ..close(),
        const Color(0xFF4285F4),
      ),
      (
        Path()
          ..moveTo(12, 23)
          ..relativeCubicTo(2.9, 0, 5.4, -1, 7.2, -2.6)
          ..relativeLineTo(-3.6, -2.7)
          ..relativeCubicTo(-1, 0.7, -2.3, 1.1, -3.7, 1.1)
          ..relativeCubicTo(-2.8, 0, -5.2, -1.9, -6, -4.5)
          ..lineTo(2.3, 17.1)
          ..relativeCubicTo(1.8, 3.5, 5.5, 5.9, 9.7, 5.9)
          ..close(),
        const Color(0xFF34A853),
      ),
      (
        Path()
          ..moveTo(6, 14.3)
          ..relativeCubicTo(-0.4, -1.1, -0.4, -2.4, 0, -3.5)
          ..lineTo(2.3, 8)
          ..relativeCubicTo(-1.3, 2.6, -1.3, 5.7, 0, 8.3)
          ..close(),
        const Color(0xFFFBBC05),
      ),
      (
        Path()
          ..moveTo(12, 5)
          ..relativeCubicTo(1.6, 0, 3, 0.5, 4.1, 1.6)
          ..relativeLineTo(3.1, -3.1)
          ..relativeCubicTo(-1.8, -1.7, -4.3, -2.7, -7.2, -2.7)
          ..relativeCubicTo(-4.2, 0, -7.9, 2.4, -9.7, 5.9)
          ..lineTo(6, 9.5)
          ..relativeCubicTo(0.8, -2.6, 3.2, -4.5, 6, -4.5)
          ..close(),
        const Color(0xFFEA4335),
      ),
    ];
    for (final (p, c) in paths) {
      canvas.drawPath(p, Paint()..color = c);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class ScreenPostSignup extends StatelessWidget {
  const ScreenPostSignup({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cards = [
      (1, l.postSignupCard1Title, l.postSignupCard1Sub),
      (2, l.postSignupCard2Title, l.postSignupCard2Sub),
      (3, l.postSignupCard3Title, l.postSignupCard3Sub),
      (4, l.postSignupCard4Title, l.postSignupCard4Sub),
    ];
    return PFrame(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PFadeInRise(
              rise: 8,
              child: Row(
                children: [
                  const PAvatar(name: 'Eli Tanudjaja', size: 36),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.postSignupWelcome('Eli'),
                        style: PType.sans(size: 14, weight: FontWeight.w600),
                      ),
                      Text(l.postSignupEyebrow, style: PType.eyebrow()),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            PFadeInRise(
              delay: const Duration(milliseconds: 80),
              rise: 10,
              child: Text(
                l.postSignupTitle,
                style: PType.serif(
                  size: 28,
                  weight: FontWeight.w500,
                  height: 1.1,
                ),
              ),
            ),
            const SizedBox(height: 24),
            for (var i = 0; i < cards.length; i++)
              PFadeInRise(
                delay: Duration(milliseconds: 180 + i * 90),
                rise: 12,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _PostSignupCard(
                    index: cards[i].$1,
                    title: cards[i].$2,
                    sub: cards[i].$3,
                  ),
                ),
              ),
            const Spacer(),
            PFadeInRise(
              delay: const Duration(milliseconds: 560),
              rise: 10,
              child: PBtn(
                label: l.postSignupPlanFirst,
                block: true,
                onPressed: () => context.go('/plans'),
              ),
            ),
            const SizedBox(height: 10),
            PFadeInRise(
              delay: const Duration(milliseconds: 620),
              rise: 8,
              child: PBtn(
                label: l.postSignupBrowseInstead,
                kind: PBtnKind.ghost,
                block: true,
                onPressed: () => context.go('/home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Highlighted card (index 1) gets a slow flame-glow breathe to draw the eye
// without urgency.
class _PostSignupCard extends StatelessWidget {
  final int index;
  final String title;
  final String sub;
  const _PostSignupCard({
    required this.index,
    required this.title,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    final isHighlight = index == 1;
    final body = Container(
      padding: const EdgeInsets.all(14),
      decoration: isHighlight
          ? pcardDecoration(
              bg: PColors.flameWash,
              borderColor: PColors.flameSoft,
            )
          : pcardDecoration(bg: PColors.creamWarm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isHighlight ? PColors.flameDeep : PColors.night,
            ),
            child: Text(
              '$index',
              style: PType.sans(
                size: 13,
                weight: FontWeight.w600,
                color: PColors.cream,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: PType.sans(size: 15, weight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(sub, style: PType.sans(size: 13, color: PColors.mute)),
              ],
            ),
          ),
        ],
      ),
    );
    if (!isHighlight) return body;
    return _SoftGlow(child: body);
  }
}

class _SoftGlow extends StatefulWidget {
  final Widget child;
  const _SoftGlow({required this.child});
  @override
  State<_SoftGlow> createState() => _SoftGlowState();
}

class _SoftGlowState extends State<_SoftGlow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.stop();
      _c.value = 0;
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
        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(PRadii.md),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE8A53D).withValues(alpha: 0.12 + 0.12 * t),
                blurRadius: 16 + 10 * t,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

// === Idle motion helpers ===
// Each runs only when `active` (current onboarding page) and respects
// MediaQuery.disableAnimationsOf. Long periods (8–22s) keep the room quiet.

class _AuroraRing extends StatefulWidget {
  final bool active;
  final double size;
  const _AuroraRing({required this.active, this.size = 240});
  @override
  State<_AuroraRing> createState() => _AuroraRingState();
}

class _AuroraRingState extends State<_AuroraRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 22000),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _AuroraRing old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce || !widget.active) {
      _c.stop();
      _c.value = 0;
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, _) {
            return CustomPaint(
              painter: _AuroraPainter(_c.value * 2 * math.pi),
            );
          },
        ),
      ),
    );
  }
}

class _AuroraPainter extends CustomPainter {
  final double rotation;
  _AuroraPainter(this.rotation);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final shader = SweepGradient(
      transform: GradientRotation(rotation),
      colors: const [
        Color(0x00E8A53D),
        Color(0x33E8A53D),
        Color(0x55F5D499),
        Color(0x22E8A53D),
        Color(0x00E8A53D),
        Color(0x1AF5D499),
        Color(0x40E8A53D),
        Color(0x00E8A53D),
      ],
      stops: const [0.0, 0.1, 0.2, 0.32, 0.5, 0.65, 0.82, 1.0],
    ).createShader(rect);
    final ringPaint = Paint()
      ..shader = shader
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawCircle(center, radius - 14, ringPaint);

    final innerPaint = Paint()
      ..color = const Color(0x14E8A53D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
    canvas.drawCircle(center, radius - 30, innerPaint);
  }

  @override
  bool shouldRepaint(covariant _AuroraPainter old) =>
      old.rotation != rotation;
}

class _LampEmber extends StatefulWidget {
  final bool active;
  final double radius;
  final Duration period;
  final double phase;
  final double dotSize;
  const _LampEmber({
    required this.active,
    required this.radius,
    required this.period,
    required this.phase,
    required this.dotSize,
  });
  @override
  State<_LampEmber> createState() => _LampEmberState();
}

class _LampEmberState extends State<_LampEmber>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.period,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _LampEmber old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce || !widget.active) {
      _c.stop();
      _c.value = 0;
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, _) {
            final theta = _c.value * 2 * math.pi + widget.phase;
            final x = math.cos(theta) * widget.radius;
            final y = math.sin(theta) * widget.radius * 0.78;
            final pulse = 0.4 + 0.6 * ((math.sin(theta * 1.3) + 1) / 2);
            return Transform.translate(
              offset: Offset(x, y),
              child: Opacity(
                opacity: pulse,
                child: Container(
                  width: widget.dotSize,
                  height: widget.dotSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: PColors.flame,
                    boxShadow: [
                      BoxShadow(
                        color: PColors.flame.withValues(alpha: 0.55),
                        blurRadius: 6,
                        spreadRadius: 1.5,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _LampSway extends StatefulWidget {
  final bool active;
  final Widget child;
  const _LampSway({required this.active, required this.child});
  @override
  State<_LampSway> createState() => _LampSwayState();
}

class _LampSwayState extends State<_LampSway>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 7200),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _LampSway old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce || !widget.active) {
      _c.stop();
      _c.value = 0;
    } else if (!_c.isAnimating) {
      _c.repeat();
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
        final theta = _c.value * 2 * math.pi;
        final angle = math.sin(theta) * (math.pi / 180) * 1.5;
        return Transform.rotate(
          alignment: Alignment.bottomCenter,
          angle: angle,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

class _FloatBob extends StatefulWidget {
  final bool active;
  final Widget child;
  final double amplitude;
  final Duration period;
  const _FloatBob({
    required this.active,
    required this.child,
    this.amplitude = 3.0,
    this.period = const Duration(milliseconds: 4800),
  });
  @override
  State<_FloatBob> createState() => _FloatBobState();
}

class _FloatBobState extends State<_FloatBob>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.period,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _FloatBob old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce || !widget.active) {
      _c.stop();
      _c.value = 0;
    } else if (!_c.isAnimating) {
      _c.repeat();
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
        final dy = math.sin(_c.value * 2 * math.pi) * widget.amplitude;
        return Transform.translate(offset: Offset(0, dy), child: child);
      },
      child: widget.child,
    );
  }
}

class _NowLine extends StatefulWidget {
  final bool active;
  final int rowCount;
  const _NowLine({required this.active, required this.rowCount});
  @override
  State<_NowLine> createState() => _NowLineState();
}

class _NowLineState extends State<_NowLine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 9000),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _NowLine old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce || !widget.active) {
      _c.stop();
      _c.value = 0;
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
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (_, c) {
          final h = c.maxHeight;
          final rowH = h / widget.rowCount;
          return AnimatedBuilder(
            animation: _c,
            builder: (_, _) {
              final t = Curves.easeInOut.transform(_c.value);
              final top = t * (h - rowH);
              return Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: top,
                    width: 2,
                    height: rowH,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: PColors.flame,
                        borderRadius: BorderRadius.circular(1),
                        boxShadow: [
                          BoxShadow(
                            color: PColors.flame.withValues(alpha: 0.55),
                            blurRadius: 6,
                            spreadRadius: 0.5,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _SparkSpin extends StatefulWidget {
  final bool active;
  final Widget child;
  const _SparkSpin({required this.active, required this.child});
  @override
  State<_SparkSpin> createState() => _SparkSpinState();
}

class _SparkSpinState extends State<_SparkSpin>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 10000),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _SparkSpin old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce || !widget.active) {
      _c.stop();
      _c.value = 0;
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(turns: _c, child: widget.child);
  }
}

class _QuoteShimmer extends StatefulWidget {
  final bool active;
  final Widget child;
  const _QuoteShimmer({required this.active, required this.child});
  @override
  State<_QuoteShimmer> createState() => _QuoteShimmerState();
}

class _QuoteShimmerState extends State<_QuoteShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 4800),
  );
  bool _reduced = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _QuoteShimmer old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    _reduced = MediaQuery.disableAnimationsOf(context);
    if (_reduced || !widget.active) {
      _c.stop();
      _c.value = 0;
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_reduced) return widget.child;
    return AnimatedBuilder(
      animation: _c,
      builder: (_, child) {
        final dx = -1.2 + _c.value * 2.6;
        return ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (rect) {
            return LinearGradient(
              begin: Alignment(dx - 0.6, 0),
              end: Alignment(dx + 0.6, 0),
              colors: const [
                PColors.ink2,
                PColors.flameDeep,
                PColors.ink2,
              ],
              stops: const [0.0, 0.5, 1.0],
            ).createShader(rect);
          },
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
