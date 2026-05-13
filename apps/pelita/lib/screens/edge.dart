import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../ui/primitives.dart';

class ScreenOffline extends StatelessWidget {
  const ScreenOffline({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: 'Pelita',
            back: false,
            eyebrow: 'Offline · last sync 12m ago',
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: PColors.creamWarm,
                border: Border.all(color: PColors.borderStrong),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  PIcon.wifi(color: PColors.flameDeep),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "You're offline",
                          style: PType.sans(size: 13, weight: FontWeight.w600),
                        ),
                        Text(
                          'Recent content cached · drafts queued',
                          style: PType.sans(size: 12, color: PColors.mute),
                        ),
                      ],
                    ),
                  ),
                  const PBtnMini(label: 'Retry'),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 80),
              children: [
                Text('CACHED & AVAILABLE', style: PType.eyebrow()),
                const SizedBox(height: 10),
                const ContentCard(
                  wide: true,
                  type: ContentType.sermon,
                  title: 'Held in his hand',
                  author: 'Pdt. Surya',
                  theme: 'perseverance',
                  len: '18 min',
                  ups: 428,
                ),
                const SizedBox(height: 10),
                const ContentCard(
                  wide: true,
                  type: ContentType.game,
                  title: 'Mountain or molehill?',
                  author: 'Linda Pong',
                  theme: 'trust',
                  len: '12 min',
                  ups: 112,
                ),
                const SizedBox(height: 10),
                const ContentCard(
                  wide: true,
                  type: ContentType.song,
                  title: 'Pelita kaki ku',
                  author: 'Ayu Wijaya',
                  theme: 'hope',
                  len: '4:12',
                  ups: 203,
                ),
                const SizedBox(height: 22),
                Text('QUEUED TO SYNC · 2', style: PType.eyebrow()),
                const SizedBox(height: 10),
                Container(
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      for (final (i, t, s) in [
                        (
                          0,
                          'Draft saved · "When obedience is quiet"',
                          'Will sync when online',
                        ),
                        (1, 'Comment posted on "Sun May 17"', 'Pending'),
                      ])
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            border: i < 1
                                ? const Border(
                                    bottom: BorderSide(color: PColors.border),
                                  )
                                : null,
                          ),
                          child: Row(
                            children: [
                              PIcon.refresh(color: PColors.flameDeep),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      t,
                                      style: PType.sans(
                                        size: 13,
                                        weight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      s,
                                      style: PType.sans(
                                        size: 11,
                                        color: PColors.mute,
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenContentRemoved extends StatelessWidget {
  const ScreenContentRemoved({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: 'Plan editor',
            trailing: [PCircleBtn(child: PIcon.more(color: PColors.ink))],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 60),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('SUN MAY 17 · DRAFT', style: PType.eyebrow()),
                      const SizedBox(height: 4),
                      Text(
                        'Sunday morning service',
                        style: PType.serif(size: 24, weight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _ElementRowSimple(
                  icon: PIcon.note(color: PColors.brick),
                  title: 'Pelita kaki ku',
                  sub: 'Song · 4 min',
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: PColors.white,
                    border: Border.all(color: PColors.brick),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: PColors.brickWash,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(child: PIcon.warn(color: PColors.brick)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Content removed by author',
                              style: PType.sans(
                                size: 14,
                                weight: FontWeight.w600,
                                color: PColors.brick,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '"The folded paper" by Linda Pong is no longer public. Your plan still works — replace this slot with something else.',
                              style: PType.sans(
                                size: 12,
                                color: PColors.ink2,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                const PBtnMini(
                                  label: 'Find replacement',
                                  bg: PColors.flame,
                                  color: PColors.white,
                                ),
                                const PBtnMini(label: 'Keep as note only'),
                                PBtnMini(label: 'Remove', color: PColors.brick),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                _ElementRowSimple(
                  icon: PIcon.doc(color: PColors.night),
                  title: 'Held in his hand',
                  sub: 'Sermon · 18 min',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ElementRowSimple extends StatelessWidget {
  final Widget icon;
  final String title;
  final String sub;
  const _ElementRowSimple({
    required this.icon,
    required this.title,
    required this.sub,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: pcardDecoration().copyWith(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: PColors.creamWarm,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(child: icon),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: PType.sans(size: 14, weight: FontWeight.w600),
                ),
                Text(sub, style: PType.sans(size: 12, color: PColors.mute)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenSuspended extends StatelessWidget {
  const ScreenSuspended({super.key});
  @override
  Widget build(BuildContext context) {
    final perms = [
      ('Browse and read', '✓'),
      ('Save drafts (private only)', '✓'),
      ('Favorite content', '✓'),
      ('Publish new content', '—'),
      ('Comment', '—'),
      ('Upvote', '—'),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(title: 'Home', back: false),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: PColors.brickWash,
                border: Border.all(color: PColors.brick),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PIcon.warn(color: PColors.brick),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your account is suspended · 6 days remaining',
                          style: PType.sans(
                            size: 13,
                            weight: FontWeight.w600,
                            color: PColors.brick,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Reported sermon "The longer road" contained an unsourced quote attributed to Tim Keller. Edit and resubmit, or contact support if you believe this was a mistake.',
                          style: PType.sans(
                            size: 12,
                            color: PColors.ink2,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: const [
                            PBtnMini(label: 'Edit content'),
                            SizedBox(width: 6),
                            PBtnMini(label: 'Email support'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 60),
              children: [
                Text('WHAT YOU CAN STILL DO', style: PType.eyebrow()),
                const SizedBox(height: 10),
                Container(
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      for (var i = 0; i < perms.length; i++)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: i < perms.length - 1
                                ? const Border(
                                    bottom: BorderSide(color: PColors.border),
                                  )
                                : null,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  perms[i].$1,
                                  style: PType.sans(size: 13),
                                ),
                              ),
                              Container(
                                width: 28,
                                height: 28,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: perms[i].$2 == '✓'
                                      ? PColors.sageWash
                                      : PColors.brickWash,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  perms[i].$2,
                                  style: PType.sans(
                                    size: 14,
                                    weight: FontWeight.w700,
                                    color: perms[i].$2 == '✓'
                                        ? PColors.sageDeep
                                        : PColors.brick,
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
        ],
      ),
    );
  }
}

class ScreenAIQuotaModal extends StatelessWidget {
  const ScreenAIQuotaModal({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PColors.night.withValues(alpha: 0.55),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: PColors.cream,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: PColors.night,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: PIcon.spark(color: PColors.flame, size: 18),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'AI USAGE · MONTHLY CAP',
                        style: PType.eyebrow(color: PColors.flameDeep),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  "You've used 30 of 30 AI generations this month.",
                  style: PType.serif(
                    size: 22,
                    weight: FontWeight.w500,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: PType.sans(
                      size: 13,
                      color: PColors.ink2,
                      height: 1.55,
                    ),
                    children: [
                      const TextSpan(
                        text:
                            'We cap AI to keep Pelita free and sustainable. Your cap resets ',
                      ),
                      TextSpan(
                        text: 'June 1',
                        style: PType.sans(
                          size: 13,
                          color: PColors.ink2,
                          weight: FontWeight.w600,
                        ),
                      ),
                      const TextSpan(text: ' (in 18 days).'),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text('THIS MONTH', style: PType.eyebrow()),
                          ),
                          Text(
                            '30 / 30',
                            style: PType.mono(
                              size: 13,
                              weight: FontWeight.w600,
                              color: PColors.ink,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: const LinearProgressIndicator(
                          value: 1,
                          minHeight: 4,
                          backgroundColor: PColors.creamWarm,
                          valueColor: AlwaysStoppedAnimation(PColors.flame),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: PBtn(
                        label: 'OK',
                        kind: PBtnKind.secondary,
                        block: true,
                        onPressed: () => context.pop(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: PBtn(
                        label: 'Write without AI',
                        block: true,
                        onPressed: () => context.pop(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ScreenDeleteAccount extends StatelessWidget {
  const ScreenDeleteAccount({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          PNav(title: 'Delete account'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 100),
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: PColors.brickWash,
                    border: Border.all(color: PColors.brick),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'This will permanently delete your account.',
                        style: PType.sans(
                          size: 13,
                          weight: FontWeight.w600,
                          color: PColors.brick,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'You have 7 days to change your mind by signing back in. After that, deletion is irreversible.',
                        style: PType.sans(
                          size: 12,
                          color: PColors.ink2,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text('WHAT HAPPENS', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final s in const [
                        'Your profile is removed.',
                        'Published content stays — author shown as Deleted user.',
                        'Favorites, follows, plans, and drafts are deleted.',
                        'Active recurring contributions are canceled.',
                        'Email is retained for legal/audit purposes only.',
                      ])
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 7),
                                child: Icon(
                                  Icons.circle,
                                  size: 4,
                                  color: PColors.ink2,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  s,
                                  style: PType.sans(
                                    size: 13,
                                    color: PColors.ink2,
                                    height: 1.8,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                RichText(
                  text: TextSpan(
                    style: PType.eyebrow(),
                    children: [
                      const TextSpan(text: 'TO CONFIRM, TYPE '),
                      TextSpan(
                        text: 'DELETE',
                        style: PType.mono(
                          size: 11,
                          weight: FontWeight.w700,
                          color: PColors.mute,
                          letterSpacing: 0.10,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: TextEditingController(text: 'DELETE'),
                  style: PType.mono(size: 16, color: PColors.ink),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: PColors.white,
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: PColors.border,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
            decoration: const BoxDecoration(
              color: PColors.cream,
              border: Border(top: BorderSide(color: PColors.border)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: PBtn(
                    label: 'Keep my account',
                    kind: PBtnKind.secondary,
                    block: true,
                    onPressed: () => context.pop(),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: PColors.brick,
                      borderRadius: BorderRadius.circular(PRadii.pill),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(PRadii.pill),
                        onTap: () => context.pop(),
                        child: Center(
                          child: Text(
                            'Permanently delete',
                            style: PType.sans(
                              size: 15,
                              weight: FontWeight.w600,
                              color: PColors.white,
                            ),
                          ),
                        ),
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

class ScreenEmptyDrafts extends StatelessWidget {
  const ScreenEmptyDrafts({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: 'Publish',
            back: false,
            eyebrow: 'Empty draft list',
            trailing: [
              PCircleBtn(
                bg: PColors.flame,
                child: PIcon.plus(color: PColors.white),
              ),
            ],
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: PColors.creamWarm,
                      ),
                      child: Center(
                        child: PIcon.doc(size: 44, color: PColors.flameDeep),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      'Nothing here yet.',
                      style: PType.serif(
                        size: 22,
                        weight: FontWeight.w500,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: 260,
                      child: Text(
                        'Start a sermon, write up a game your group loves, or add a song. Pelita can help with the first draft.',
                        textAlign: TextAlign.center,
                        style: PType.sans(
                          size: 14,
                          color: PColors.mute,
                          height: 1.55,
                        ),
                      ),
                    ),
                    const SizedBox(height: 26),
                    SizedBox(
                      width: 280,
                      child: Column(
                        children: [
                          PBtn(
                            label: 'Draft a sermon with Pelita',
                            block: true,
                            icon: PIcon.spark(size: 12, color: PColors.night),
                          ),
                          const SizedBox(height: 8),
                          const PBtn(
                            label: 'Add a song',
                            kind: PBtnKind.secondary,
                            block: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenAdminQueue extends StatelessWidget {
  const ScreenAdminQueue({super.key});
  @override
  Widget build(BuildContext context) {
    final items = [
      (
        'High',
        const Color(0xFFFFB1A9),
        const Color(0x4DB8554B),
        'Heretical',
        'Letting go of doctrine',
        'Anonymous · 3 reports',
        '2h',
      ),
      (
        'Med',
        PColors.flameSoft,
        const Color(0x33E8A53D),
        'Copyright',
        'A patient grace',
        'Bryan Ng · 1 report',
        '6h',
      ),
      (
        'Low',
        const Color(0xC7FFFFFF),
        const Color(0x1AFFFFFF),
        'AI flag',
        'When the door is shut',
        'Eli Tanudjaja · auto',
        '1d',
      ),
      (
        'Low',
        const Color(0xC7FFFFFF),
        const Color(0x1AFFFFFF),
        'Spam',
        '5 short songs from one new account',
        'New user · 4 items',
        '2d',
      ),
    ];
    return PFrame(
      dark: true,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ADMIN · MODERATION QUEUE',
                        style: PType.eyebrow(color: PColors.flameSoft),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '12 items pending',
                        style: PType.serif(
                          size: 24,
                          weight: FontWeight.w500,
                          color: PColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: PColors.white.withValues(alpha: 0.08),
                    border: Border.all(
                      color: PColors.white.withValues(alpha: 0.28),
                    ),
                  ),
                  child: Center(child: PIcon.filter(color: PColors.white)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
            child: Row(
              children: [
                for (var i = 0; i < 3; i++) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: i == 0
                          ? PColors.flame
                          : PColors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      const ['All · 12', 'Reports · 8', 'AI-flagged · 4'][i],
                      style: PType.sans(
                        size: 13,
                        weight: FontWeight.w600,
                        color: i == 0 ? PColors.night : PColors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                ],
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: [
                for (final it in items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: PColors.white.withValues(alpha: 0.08),
                        border: Border.all(
                          color: PColors.white.withValues(alpha: 0.16),
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: it.$3,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  it.$1.toUpperCase(),
                                  style: PType.sans(
                                    size: 10,
                                    weight: FontWeight.w700,
                                    color: it.$2,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: PColors.white.withValues(alpha: 0.10),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  it.$4.toUpperCase(),
                                  style: PType.sans(
                                    size: 10,
                                    weight: FontWeight.w600,
                                    color: PColors.white.withValues(
                                      alpha: 0.92,
                                    ),
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                it.$7,
                                style: PType.mono(
                                  size: 11,
                                  color: PColors.white.withValues(alpha: 0.72),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            it.$5,
                            style: PType.serif(
                              size: 17,
                              weight: FontWeight.w500,
                              color: PColors.white,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            it.$6,
                            style: PType.sans(
                              size: 12,
                              color: PColors.white.withValues(alpha: 0.78),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              _AdminBtn(label: 'Dismiss'),
                              const SizedBox(width: 6),
                              _AdminBtn(
                                label: 'Review →',
                                bg: PColors.flame,
                                color: PColors.night,
                              ),
                              const Spacer(),
                              _AdminBtn(
                                label: 'Unpublish',
                                bg: const Color(0x47B8554B),
                                color: const Color(0xFFFFB1A9),
                                borderColor: const Color(0x59FFB1A9),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminBtn extends StatelessWidget {
  final String label;
  final Color? bg;
  final Color? color;
  final Color? borderColor;
  const _AdminBtn({required this.label, this.bg, this.color, this.borderColor});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg ?? PColors.white.withValues(alpha: 0.12),
        border: Border.all(
          color: borderColor ?? PColors.white.withValues(alpha: 0.22),
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: PType.sans(
          size: 12,
          weight: FontWeight.w600,
          color: color ?? PColors.white,
        ),
      ),
    );
  }
}

class ScreenAdminFeatured extends StatelessWidget {
  const ScreenAdminFeatured({super.key});
  @override
  Widget build(BuildContext context) {
    final items = [
      ('When obedience is quiet', 'Maya Chen', PColors.flame),
      ('Two stones, one promise', 'Bryan Ng', const Color(0xFFB5D4B8)),
      ('Pelita kaki ku', 'Ayu Wijaya', const Color(0xFFF0B6AC)),
      ('Held in his hand', 'Pdt. Surya', PColors.flame),
      ('Mountain or molehill?', 'Linda Pong', const Color(0xFFB5D4B8)),
    ];
    return PFrame(
      dark: true,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ADMIN · FEATURED',
                  style: PType.eyebrow(color: PColors.flameSoft),
                ),
                const SizedBox(height: 4),
                Text(
                  'Week of May 12',
                  style: PType.serif(
                    size: 22,
                    weight: FontWeight.w500,
                    color: PColors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '5 / 8 slots filled · publishes Sun 6 AM',
                  style: PType.sans(
                    size: 12,
                    color: PColors.white.withValues(alpha: 0.82),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: [
                for (var i = 0; i < items.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: PColors.white.withValues(alpha: 0.08),
                        border: Border.all(
                          color: PColors.white.withValues(alpha: 0.16),
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: PColors.flame,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${i + 1}',
                              style: PType.sans(
                                size: 11,
                                weight: FontWeight.w700,
                                color: PColors.night,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: PColors.flame.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(child: PIcon.doc(color: items[i].$3)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  items[i].$1,
                                  style: PType.serif(
                                    size: 14,
                                    weight: FontWeight.w500,
                                    color: PColors.white,
                                  ),
                                ),
                                Text(
                                  items[i].$2,
                                  style: PType.sans(
                                    size: 11,
                                    color: PColors.white.withValues(
                                      alpha: 0.78,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PIcon.drag(
                            color: PColors.white.withValues(alpha: 0.7),
                          ),
                        ],
                      ),
                    ),
                  ),
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: PColors.flame.withValues(alpha: 0.10),
                    border: Border.all(
                      color: PColors.flame.withValues(alpha: 0.45),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PIcon.plus(size: 14, color: PColors.flameSoft),
                      const SizedBox(width: 6),
                      Text(
                        'Add slot 6',
                        style: PType.sans(
                          size: 13,
                          weight: FontWeight.w600,
                          color: PColors.flameSoft,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'EDITORIAL NOTE',
                  style: PType.eyebrow(
                    color: PColors.white.withValues(alpha: 0.72),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: PColors.white.withValues(alpha: 0.08),
                    border: Border.all(
                      color: PColors.white.withValues(alpha: 0.16),
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '"On perseverance: four pieces this week each look at it differently — the long obedience, the small grip, the patient season."',
                    style: PType.serif(
                      size: 13,
                      color: PColors.white,
                      height: 1.55,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
