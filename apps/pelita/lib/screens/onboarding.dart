import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../ui/primitives.dart';

class _OnboardWrap extends StatelessWidget {
  final int idx;
  final int total = 3;
  final Widget child;
  final String primary;
  final String? secondary;
  final VoidCallback onPrimary;
  const _OnboardWrap({
    required this.idx,
    required this.child,
    required this.primary,
    required this.onPrimary,
    this.secondary,
  });
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
            child: Row(
              children: [
                const PelitaMark(size: 22),
                const SizedBox(width: 8),
                Text(
                  'Pelita',
                  style: PType.serif(size: 17, weight: FontWeight.w500),
                ),
                const Spacer(),
                PBtn(
                  label: 'Skip',
                  kind: PBtnKind.ghost,
                  small: true,
                  onPressed: () => context.go('/signin'),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 24, 28, 24),
              child: Center(child: child),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 0, 28, 36),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(total, (i) {
                    final active = i == idx;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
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
                PBtn(label: primary, block: true, onPressed: onPrimary),
                if (secondary != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      secondary!,
                      style: PType.sans(size: 13, color: PColors.mute),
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

class _OnboardArt extends StatelessWidget {
  final Widget child;
  final String hint;
  const _OnboardArt({required this.child, required this.hint});
  @override
  Widget build(BuildContext context) {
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
        Text(hint.toUpperCase(), style: PType.eyebrow()),
      ],
    );
  }
}

class ScreenWelcome1 extends StatelessWidget {
  const ScreenWelcome1({super.key});
  @override
  Widget build(BuildContext context) {
    return _OnboardWrap(
      idx: 0,
      primary: 'Continue',
      onPrimary: () => context.go('/welcome2'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _OnboardArt(
            hint: 'A lamp to your feet',
            child: PelitaMark(size: 92),
          ),
          const SizedBox(height: 56),
          Text(
            'Browse sermons, games & songs from churches around the world.',
            textAlign: TextAlign.center,
            style: PType.serif(size: 32, weight: FontWeight.w500, height: 1.1),
          ),
          const SizedBox(height: 14),
          Text(
            'A growing, human-authored library — quietly assisted by AI, always claimed by people.',
            textAlign: TextAlign.center,
            style: PType.sans(size: 15, color: PColors.mute, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class ScreenWelcome2 extends StatelessWidget {
  const ScreenWelcome2({super.key});
  @override
  Widget build(BuildContext context) {
    final rows = [
      ('Welcome', '5m'),
      ('Worship · 3 songs', '12m'),
      ('Sermon · 15m', '15m'),
      ('Response', '8m'),
      ('Closing', '5m'),
    ];
    return _OnboardWrap(
      idx: 1,
      primary: 'Continue',
      onPrimary: () => context.go('/welcome3'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _OnboardArt(
            hint: 'Service Builder',
            child: Container(
              width: 130,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: PColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: PColors.border),
                boxShadow: PShadows.md,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < rows.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(rows[i].$1, style: PType.sans(size: 9)),
                          ),
                          Text(
                            rows[i].$2,
                            style: PType.sans(size: 9, color: PColors.mute),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 56),
          Text(
            'Plan complete services in minutes.',
            textAlign: TextAlign.center,
            style: PType.serif(size: 32, weight: FontWeight.w500, height: 1.1),
          ),
          const SizedBox(height: 14),
          Text(
            'Set a theme. Pelita suggests games, songs, and sermon outlines that all reinforce it.',
            textAlign: TextAlign.center,
            style: PType.sans(size: 15, color: PColors.mute, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class ScreenWelcome3 extends StatelessWidget {
  const ScreenWelcome3({super.key});
  @override
  Widget build(BuildContext context) {
    return _OnboardWrap(
      idx: 2,
      primary: 'Get started',
      secondary: 'You can sign in later — browsing is free.',
      onPrimary: () => context.go('/signin'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _OnboardArt(
            hint: 'AI helps. You decide.',
            child: Container(
              width: 156,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: PColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: PColors.border),
                boxShadow: PShadows.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: PColors.night,
                        ),
                        child: Center(
                          child: PIcon.spark(size: 10, color: PColors.flame),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'PELITA SUGGESTS',
                        style: PType.mono(
                          size: 8,
                          color: PColors.flameDeep,
                          letterSpacing: 0.12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '"Opening with a quiet song lowers the room\'s pulse before the sermon…"',
                    style: PType.serif(
                      size: 10,
                      height: 1.5,
                      fontStyle: FontStyle.italic,
                      color: PColors.ink2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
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
                            'Edit',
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
                            'Regenerate',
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
                ],
              ),
            ),
          ),
          const SizedBox(height: 56),
          Text(
            'Powered by AI',
            textAlign: TextAlign.center,
            style: PType.serif(size: 32, weight: FontWeight.w500, height: 1.1),
          ),
          const SizedBox(height: 14),
          Text(
            'Pelita drafts outlines, suggests songs, balances pacing — but every word that goes out is claimed and edited by a human.',
            textAlign: TextAlign.center,
            style: PType.sans(size: 15, color: PColors.mute, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class ScreenSignInModal extends StatelessWidget {
  const ScreenSignInModal({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PColors.night.withValues(alpha: 0.55),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const Spacer(),
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: PColors.cream,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x261A2238),
                    blurRadius: 40,
                    offset: Offset(0, -20),
                  ),
                ],
              ),
              padding: const EdgeInsets.only(bottom: 42),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 10, bottom: 18),
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: PColors.borderStrong,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sign in to continue',
                          style: PType.serif(
                            size: 28,
                            weight: FontWeight.w500,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Browsing is always free. Sign in to favorite, plan services, follow authors, and contribute.',
                          style: PType.sans(
                            size: 14,
                            color: PColors.mute,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 28),
                        PBtn(
                          label: 'Continue with Apple',
                          kind: PBtnKind.night,
                          block: true,
                          height: 52,
                          icon: const _AppleLogo(),
                          onPressed: () => context.go('/post-signup'),
                        ),
                        const SizedBox(height: 10),
                        PBtn(
                          label: 'Continue with Google',
                          kind: PBtnKind.secondary,
                          block: true,
                          height: 52,
                          icon: const _GoogleLogo(),
                          onPressed: () => context.go('/post-signup'),
                        ),
                        const SizedBox(height: 18),
                        Center(
                          child: Text(
                            'By continuing you agree to our Terms and Privacy Policy.',
                            textAlign: TextAlign.center,
                            style: PType.sans(
                              size: 12,
                              color: PColors.mute,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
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
    final cards = [
      (1, 'Your library', 'Drafts, published content, shared with you.'),
      (2, 'Service Builder', 'Type a theme — Pelita does the rest.'),
      (3, 'Sharing with team', 'A link is enough. No app required.'),
      (4, 'Your author profile', 'Where your work lives over time.'),
    ];
    return PFrame(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const PAvatar(name: 'Eli Tanudjaja', size: 36),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: PType.sans(size: 14),
                        children: [
                          const TextSpan(text: 'Welcome, '),
                          TextSpan(
                            text: 'Eli',
                            style: PType.sans(
                              size: 14,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text('4 QUICK THINGS', style: PType.eyebrow()),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              "You're set up.\nHere's what's inside.",
              style: PType.serif(
                size: 28,
                weight: FontWeight.w500,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 24),
            ...cards.map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: pcardDecoration(),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: c.$1 == 1 ? PColors.night : PColors.creamWarm,
                        ),
                        child: Text(
                          '${c.$1}',
                          style: PType.sans(
                            size: 13,
                            weight: FontWeight.w600,
                            color: c.$1 == 1 ? PColors.cream : PColors.ink,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              c.$2,
                              style: PType.sans(
                                size: 15,
                                weight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              c.$3,
                              style: PType.sans(size: 13, color: PColors.mute),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Spacer(),
            PBtn(
              label: 'Plan my first service',
              block: true,
              onPressed: () => context.go('/plans'),
            ),
            const SizedBox(height: 10),
            PBtn(
              label: 'Browse the library instead',
              kind: PBtnKind.ghost,
              block: true,
              onPressed: () => context.go('/home'),
            ),
          ],
        ),
      ),
    );
  }
}
