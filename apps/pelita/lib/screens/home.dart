import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../ui/primitives.dart';

class ScreenHome extends ConsumerWidget {
  const ScreenHome({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signedIn = ref.watch(authProvider).signedIn;
    return signedIn ? const ScreenHomeSignedIn() : const ScreenHomeAnon();
  }
}

class _HomeHeader extends ConsumerWidget {
  final bool signedIn;
  const _HomeHeader({required this.signedIn});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const PelitaMark(size: 26),
              const SizedBox(width: 8),
              Text(
                'Pelita',
                style: PType.serif(size: 22, weight: FontWeight.w500),
              ),
              const Spacer(),
              PCircleBtn(
                child: PIcon.globe(color: PColors.ink),
                onTap: () => context.push('/account/language'),
              ),
              if (signedIn)
                Stack(
                  children: [
                    PCircleBtn(
                      child: PIcon.bell(color: PColors.ink),
                      onTap: () => context.push('/account/notifications'),
                    ),
                    const Positioned(top: 8, right: 9, child: _Dot()),
                  ],
                ),
              IconButton(
                icon: const Icon(Icons.swap_horiz, color: PColors.mute),
                tooltip: 'Toggle signed-in / anonymous',
                onPressed: () => ref.read(authProvider.notifier).toggle(),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (signedIn) ...[
            Text('SUNDAY IN 2 DAYS', style: PType.eyebrow()),
            const SizedBox(height: 4),
            Text(
              'Good morning, Eli.',
              style: PType.serif(
                size: 28,
                weight: FontWeight.w500,
                height: 1.1,
              ),
            ),
          ] else
            Text(
              'Find something to share\nthis Sunday.',
              style: PType.serif(
                size: 28,
                weight: FontWeight.w500,
                height: 1.1,
              ),
            ),
          const SizedBox(height: 16),
          InkWell(
            onTap: () => context.push('/home/search'),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: PColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: PColors.border),
              ),
              child: Row(
                children: [
                  PIcon.search(color: PColors.mute),
                  const SizedBox(width: 10),
                  Text(
                    'Search themes, sermons, games…',
                    style: PType.sans(size: 15, color: PColors.mute),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: PColors.flame,
        border: Border.all(color: PColors.cream, width: 1.5),
      ),
    );
  }
}

class ScreenHomeSignedIn extends StatelessWidget {
  const ScreenHomeSignedIn({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          const _HomeHeader(signedIn: true),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('CONTINUE WORKING', style: PType.eyebrow()),
                      const SizedBox(height: 10),
                      InkWell(
                        onTap: () => context.push('/plans/editor'),
                        borderRadius: BorderRadius.circular(PRadii.lg),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(PRadii.lg),
                          child: Container(
                            decoration: pcardDecoration(),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 44,
                                        height: 44,
                                        decoration: BoxDecoration(
                                          color: PColors.flameWash,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Center(
                                          child: PIcon.plans(
                                            color: PColors.flameDeep,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'DRAFT · SUN MAY 17',
                                              style: PType.eyebrow(),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              'Held in his hand — perseverance',
                                              style: PType.serif(
                                                size: 17,
                                                weight: FontWeight.w500,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '4 elements · ~28 min · 2 still need content',
                                              style: PType.sans(
                                                size: 12,
                                                color: PColors.mute,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      PIcon.chev(color: PColors.mute),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 4,
                                  color: PColors.creamWarm,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 65,
                                        child: Container(color: PColors.flame),
                                      ),
                                      const Expanded(
                                        flex: 35,
                                        child: SizedBox(),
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
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('FEATURED THIS WEEK', style: PType.eyebrow()),
                      const SizedBox(height: 2),
                      Text(
                        'Curated by the team',
                        style: PType.serif(size: 22, weight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 230,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    children: [
                      ContentCard(
                        type: ContentType.sermon,
                        title: 'When obedience is quiet',
                        author: 'Maya Chen',
                        theme: 'obedience',
                        len: '15 min',
                        ups: 142,
                        onTap: () => context.push('/home/sermon'),
                      ),
                      const SizedBox(width: 12),
                      ContentCard(
                        type: ContentType.game,
                        title: 'Two stones, one promise',
                        author: 'Bryan Ng',
                        theme: 'trust',
                        len: '10 min',
                        ups: 86,
                        onTap: () => context.push('/home/game'),
                      ),
                      const SizedBox(width: 12),
                      ContentCard(
                        type: ContentType.song,
                        title: 'Pelita kaki ku',
                        author: 'Ayu Wijaya',
                        theme: 'hope',
                        len: '4:12',
                        ups: 203,
                        onTap: () => context.push('/home/song'),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 24, 18, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('BROWSE', style: PType.eyebrow()),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          for (final t in [
                            (
                              'Sermons',
                              '84 this week',
                              PColors.night,
                              PIcon.doc,
                              '/home/category/sermons',
                            ),
                            (
                              'Games',
                              '31 this week',
                              PColors.sage,
                              PIcon.game,
                              '/home/game',
                            ),
                            (
                              'Songs',
                              '312 this week',
                              PColors.brick,
                              PIcon.note,
                              '/home/song',
                            ),
                          ]) ...[
                            Expanded(
                              child: InkWell(
                                onTap: () => context.push(t.$5),
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: pcardDecoration().copyWith(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 32,
                                        height: 32,
                                        decoration: BoxDecoration(
                                          color: PColors.creamWarm,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Center(
                                          child: t.$4(color: t.$3, size: 18),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        t.$1,
                                        style: PType.sans(
                                          size: 14,
                                          weight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        t.$2,
                                        style: PType.sans(
                                          size: 11,
                                          color: PColors.mute,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (t.$1 != 'Songs') const SizedBox(width: 8),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 24, 18, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Text(
                          'From people you follow',
                          style: PType.serif(size: 20, weight: FontWeight.w500),
                        ),
                      ),
                      Text(
                        'See all',
                        style: PType.sans(
                          size: 13,
                          weight: FontWeight.w600,
                          color: PColors.flameDeep,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    children: [
                      ContentCard(
                        type: ContentType.sermon,
                        title: 'A patient grace',
                        author: 'Bryan Ng',
                        theme: 'grace',
                        len: '12 min',
                        ups: 38,
                        wide: true,
                        onTap: () => context.push('/home/sermon'),
                      ),
                      const SizedBox(height: 10),
                      ContentCard(
                        type: ContentType.game,
                        title: 'Whispers across the room',
                        author: 'Ruth Halim',
                        theme: 'community',
                        len: '8 min',
                        ups: 19,
                        ai: true,
                        wide: true,
                        onTap: () => context.push('/home/game'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenHomeAnon extends StatelessWidget {
  const ScreenHomeAnon({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          const _HomeHeader(signedIn: false),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 24, 18, 0),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: PColors.night,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: -30,
                          right: -30,
                          child: Opacity(
                            opacity: 0.18,
                            child: const PelitaMark(size: 140),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'FEATURED · WEEK OF MAY 12',
                              style: PType.eyebrow(color: PColors.flameSoft),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: 260,
                              child: Text(
                                'The smallness of mercy, the bigness of grace',
                                style: PType.serif(
                                  size: 26,
                                  weight: FontWeight.w500,
                                  color: PColors.cream,
                                  height: 1.12,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'A 5-week series on the parables — sermons, songs, and one game.',
                              style: PType.sans(
                                size: 13,
                                color: PColors.cream.withValues(alpha: 0.8),
                              ),
                            ),
                            const SizedBox(height: 16),
                            PBtn(
                              label: 'Explore series',
                              small: true,
                              onPressed: () =>
                                  context.push('/home/category/sermons'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 24, 18, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('TRENDING', style: PType.eyebrow()),
                      const SizedBox(height: 2),
                      Text(
                        'What leaders are using',
                        style: PType.serif(size: 22, weight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 230,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    children: const [
                      ContentCard(
                        type: ContentType.sermon,
                        title: 'Held in his hand',
                        author: 'Pdt. Surya',
                        theme: 'perseverance',
                        len: '18 min',
                        ups: 428,
                      ),
                      SizedBox(width: 12),
                      ContentCard(
                        type: ContentType.game,
                        title: 'Mountain or molehill?',
                        author: 'Linda Pong',
                        theme: 'trust',
                        len: '12 min',
                        ups: 112,
                      ),
                      SizedBox(width: 12),
                      ContentCard(
                        type: ContentType.song,
                        title: 'Dalam terang-Mu',
                        author: 'Levi Saputra',
                        theme: 'worship',
                        len: '3:48',
                        ups: 356,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 24, 18, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('EXPLORE BY THEME', style: PType.eyebrow()),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final t in const [
                            'forgiveness',
                            'faith',
                            'hope',
                            'grace',
                            'perseverance',
                            'identity',
                            'prayer',
                            'suffering',
                            'joy',
                            'obedience',
                            'mercy',
                            'thanksgiving',
                            'community',
                          ])
                            PChip(t),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 24, 18, 0),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: PColors.creamWarm,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: PColors.borderStrong,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Plan, share, contribute',
                                style: PType.serif(
                                  size: 17,
                                  weight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Sign in to favorite content, build service plans, and follow authors.',
                                style: PType.sans(
                                  size: 13,
                                  color: PColors.mute,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        PBtn(
                          label: 'Sign in',
                          small: true,
                          onPressed: () => context.push('/signin'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenSearchEmpty extends StatelessWidget {
  const ScreenSearchEmpty({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => context.push('/home/search/results'),
                    child: Container(
                      height: 44,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: PColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: PColors.flame, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: PColors.flameWash.withValues(alpha: 0.7),
                            blurRadius: 0,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          PIcon.search(color: PColors.mute),
                          const SizedBox(width: 8),
                          Text(
                            'Search',
                            style: PType.sans(size: 15, color: PColors.mute),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(
                    'Cancel',
                    style: PType.sans(
                      size: 15,
                      weight: FontWeight.w600,
                      color: PColors.flameDeep,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              children: [
                Text('RECENT', style: PType.eyebrow()),
                const SizedBox(height: 10),
                for (final s in const [
                  'mercy',
                  'perseverance for teens',
                  'communion songs in ID',
                  'kids icebreaker',
                ])
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: PColors.border)),
                    ),
                    child: Row(
                      children: [
                        PIcon.clock(color: PColors.mute),
                        const SizedBox(width: 12),
                        Expanded(child: Text(s, style: PType.sans(size: 15))),
                        PIcon.close(color: PColors.mute),
                      ],
                    ),
                  ),
                const SizedBox(height: 24),
                Text('SUGGESTED THEMES', style: PType.eyebrow()),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final t in const [
                      'Advent',
                      'identity',
                      'leadership',
                      'family',
                      'suffering',
                      'thanksgiving',
                      'discipleship',
                      'service',
                    ])
                      PChip(t),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenSearchResults extends StatelessWidget {
  const ScreenSearchResults({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
            decoration: const BoxDecoration(
              color: PColors.cream,
              border: Border(bottom: BorderSide(color: PColors.border)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 44,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: PColors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: PColors.border),
                        ),
                        child: Row(
                          children: [
                            PIcon.search(color: PColors.mute),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'perseverance',
                                style: PType.sans(size: 15),
                              ),
                            ),
                            PIcon.close(color: PColors.mute),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: Text(
                        'Cancel',
                        style: PType.sans(
                          size: 15,
                          weight: FontWeight.w600,
                          color: PColors.flameDeep,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 30,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      PChip(
                        'Filters · 2',
                        active: true,
                        icon: PIcon.filter(size: 12),
                      ),
                      const SizedBox(width: 6),
                      const PChip('All types'),
                      const SizedBox(width: 6),
                      const PChip('Adults'),
                      const SizedBox(width: 6),
                      const PChip('English'),
                      const SizedBox(width: 6),
                      const PChip('Newest'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
            child: Row(
              children: [
                Expanded(child: Text('23 RESULTS', style: PType.eyebrow())),
                Row(
                  children: [
                    Text(
                      'Most upvoted',
                      style: PType.sans(size: 13, color: PColors.ink2),
                    ),
                    const SizedBox(width: 4),
                    PIcon.chevDown(color: PColors.ink2),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: [
                ContentCard(
                  wide: true,
                  type: ContentType.sermon,
                  title: 'Held in his hand',
                  author: 'Pdt. Surya',
                  theme: 'perseverance',
                  len: '18 min',
                  ups: 428,
                  onTap: () => context.push('/home/sermon'),
                ),
                const SizedBox(height: 10),
                const ContentCard(
                  wide: true,
                  type: ContentType.sermon,
                  title: 'The long obedience',
                  author: 'Maya Chen',
                  theme: 'perseverance',
                  len: '22 min',
                  ups: 211,
                ),
                const SizedBox(height: 10),
                const ContentCard(
                  wide: true,
                  type: ContentType.game,
                  title: 'Mountain or molehill?',
                  author: 'Linda Pong',
                  theme: 'perseverance',
                  len: '12 min',
                  ups: 112,
                  ai: true,
                ),
                const SizedBox(height: 10),
                const ContentCard(
                  wide: true,
                  type: ContentType.song,
                  title: 'Step by step',
                  author: 'Ayu Wijaya',
                  theme: 'perseverance',
                  len: '4:30',
                  ups: 87,
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenCategoryBrowse extends StatelessWidget {
  const ScreenCategoryBrowse({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: 'Sermons',
            eyebrow: '84 published this week',
            trailing: [PCircleBtn(child: PIcon.filter(color: PColors.ink))],
          ),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: [
                for (var i = 0; i < 5; i++) ...[
                  PChip(
                    [
                      'All',
                      'Devotional',
                      'Expository',
                      'Evangelistic',
                      'Testimonial',
                    ][i],
                    active: i == 0,
                  ),
                  const SizedBox(width: 6),
                ],
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: const [
                ContentCard(
                  wide: true,
                  type: ContentType.sermon,
                  title: 'Held in his hand',
                  author: 'Pdt. Surya',
                  theme: 'perseverance',
                  len: '18 min',
                  ups: 428,
                ),
                SizedBox(height: 10),
                ContentCard(
                  wide: true,
                  type: ContentType.sermon,
                  title: 'When obedience is quiet',
                  author: 'Maya Chen',
                  theme: 'obedience',
                  len: '15 min',
                  ups: 142,
                ),
                SizedBox(height: 10),
                ContentCard(
                  wide: true,
                  type: ContentType.sermon,
                  title: 'A patient grace',
                  author: 'Bryan Ng',
                  theme: 'grace',
                  len: '12 min',
                  ups: 38,
                ),
                SizedBox(height: 10),
                ContentCard(
                  wide: true,
                  type: ContentType.sermon,
                  title: 'On second chances',
                  author: 'Pdt. Surya',
                  theme: 'forgiveness',
                  len: '20 min',
                  ups: 89,
                ),
                SizedBox(height: 10),
                ContentCard(
                  wide: true,
                  type: ContentType.sermon,
                  title: 'The room with one chair',
                  author: 'Ruth Halim',
                  theme: 'suffering',
                  len: '14 min',
                  ups: 56,
                  ai: true,
                ),
                SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenContentSermon extends StatelessWidget {
  const ScreenContentSermon({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Row(
              children: [
                PCircleBtn(
                  child: PIcon.back(color: PColors.ink),
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                const Spacer(),
                PCircleBtn(child: PIcon.share(color: PColors.ink)),
                PCircleBtn(child: PIcon.more(color: PColors.ink)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
              children: [
                Text('SERMON · 18 MINUTES', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Text(
                  'Held in his hand',
                  style: PType.serif(
                    size: 32,
                    weight: FontWeight.w500,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'A meditation on perseverance from Romans 8:28–30.',
                  style: PType.sans(size: 15, color: PColors.ink2),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    const PAvatar(name: 'Pdt Surya', size: 36),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pdt. Surya Pranata',
                            style: PType.sans(
                              size: 14,
                              weight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '14 SERMONS · 2.3K UPVOTES',
                            style: PType.eyebrow(),
                          ),
                        ],
                      ),
                    ),
                    PBtn(
                      label: 'Follow',
                      kind: PBtnKind.secondary,
                      small: true,
                      onPressed: () => context.push('/home/author'),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    PTag('perseverance'),
                    PTag('hope'),
                    PTag('Adults · Mixed', kind: PTagKind.outline),
                    PTag('Devotional', kind: PTagKind.outline),
                    PTag('English', kind: PTagKind.outline),
                  ],
                ),
                const SizedBox(height: 22),
                const Divider(color: PColors.border, height: 1),
                const SizedBox(height: 22),
                const Center(child: POrnament('Romans 8:28–30')),
                const SizedBox(height: 18),
                Text(
                  "I want to start with a small thing you've probably done a hundred times — held something fragile in your hand. A bird that flew into a window. A child's drawing. A grandparent's wedding ring.",
                  style: PType.serif(
                    size: 17,
                    height: 1.55,
                    weight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  "You know the grip. Loose enough not to crush. Firm enough not to drop.",
                  style: PType.serif(
                    size: 17,
                    height: 1.55,
                    weight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  "That, says Paul, is the grip of God on his people.",
                  style: PType.serif(
                    size: 17,
                    height: 1.55,
                    weight: FontWeight.w500,
                    color: PColors.flameDeep,
                  ),
                ),
                const SizedBox(height: 22),
                Text('OUTLINE', style: PType.eyebrow()),
                const SizedBox(height: 10),
                Container(
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      for (final (i, t, d) in const [
                        (1, 'A small grip', '3 min'),
                        (2, 'What Paul says about being held', '6 min'),
                        (3, 'How it changes Tuesday morning', '5 min'),
                        (4, 'Closing prayer', '4 min'),
                      ])
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            border: i == 4
                                ? null
                                : const Border(
                                    bottom: BorderSide(color: PColors.border),
                                  ),
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 18,
                                child: Text(
                                  '$i',
                                  style: PType.mono(
                                    size: 11,
                                    color: PColors.mute,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(t, style: PType.sans(size: 14)),
                              ),
                              Text(
                                d,
                                style: PType.mono(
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
          Container(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
            decoration: const BoxDecoration(
              color: PColors.cream,
              border: Border(top: BorderSide(color: PColors.border)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: PColors.borderStrong,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        PIcon.heart(color: PColors.ink),
                        const SizedBox(width: 6),
                        Text(
                          'Favorite',
                          style: PType.sans(size: 14, weight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: PColors.flameWash,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: PColors.borderStrong,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        PIcon.thumb(color: PColors.flameDeep),
                        const SizedBox(width: 6),
                        Text(
                          '428',
                          style: PType.sans(
                            size: 14,
                            weight: FontWeight.w600,
                            color: PColors.flameDeep,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                PBtn(
                  label: 'Add to plan',
                  icon: PIcon.plus(size: 16, color: PColors.night),
                  onPressed: () => context.push('/home/add-to-plan'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenContentGame extends StatelessWidget {
  const ScreenContentGame({super.key});
  @override
  Widget build(BuildContext context) {
    final meta = [
      (PIcon.users, 'Group size', 'Medium · 10–30'),
      (PIcon.clock, 'Time', '12 minutes'),
      (PIcon.flame, 'Energy', 'Medium'),
      (PIcon.note, 'Materials', 'Paper, pens'),
    ];
    final steps = [
      "Hand every person a slip of paper. They write down something they've been worried about this week.",
      "Pair them off. Each pair reads each other's slip aloud, then decides: mountain or molehill?",
      'Form fours. Vote again. Watch what happens to the worries that started as mountains.',
      'Debrief: which ones stayed mountains? What does it mean that more eyes shrink most of them?',
    ];
    return PFrame(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Row(
              children: [
                PCircleBtn(
                  child: PIcon.back(color: PColors.ink),
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                const Spacer(),
                PCircleBtn(child: PIcon.share(color: PColors.ink)),
                PCircleBtn(child: PIcon.more(color: PColors.ink)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 100),
              children: [
                Text('GAME · 12 MIN · MEDIUM ENERGY', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Text(
                  'Mountain or molehill?',
                  style: PType.serif(
                    size: 30,
                    weight: FontWeight.w500,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'A group decision-making game about scale, trust, and what\'s actually worth worrying about.',
                  style: PType.sans(size: 14, color: PColors.ink2),
                ),
                const SizedBox(height: 16),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 2.1,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  children: [
                    for (final m in meta)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: pcardDecoration().copyWith(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                m.$1(color: PColors.mute, size: 14),
                                const SizedBox(width: 6),
                                Text(
                                  m.$2.toUpperCase(),
                                  style: PType.eyebrow(),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              m.$3,
                              style: PType.sans(
                                size: 14,
                                weight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 22),
                Text('HOW TO PLAY', style: PType.eyebrow()),
                const SizedBox(height: 10),
                for (var i = 0; i < steps.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 26,
                          height: 26,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: PColors.night,
                          ),
                          child: Text(
                            '${i + 1}',
                            style: PType.sans(
                              size: 12,
                              weight: FontWeight.w600,
                              color: PColors.flame,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            steps[i],
                            style: PType.sans(size: 14, height: 1.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),
                Text('VARIATION', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: PColors.creamWarm,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'For teens: use anonymous slips and skip the pairs — go straight to fours. The anonymity helps.',
                    style: PType.sans(
                      size: 13,
                      color: PColors.ink2,
                      height: 1.5,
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

class ScreenContentSong extends StatelessWidget {
  const ScreenContentSong({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Row(
              children: [
                PCircleBtn(
                  child: PIcon.back(color: PColors.ink),
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                const Spacer(),
                PCircleBtn(child: PIcon.share(color: PColors.ink)),
                PCircleBtn(child: PIcon.more(color: PColors.ink)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 100),
              children: [
                Text('SONG · 4:12 · REFLECTIVE', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Text(
                  'Pelita kaki ku',
                  style: PType.serif(
                    size: 30,
                    weight: FontWeight.w500,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Words by Ayu Wijaya. Based on Psalm 119:105. Key of G.',
                  style: PType.sans(size: 14, color: PColors.ink2),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: PColors.creamWarm,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "Lyrics live with the song's authors and rights holders. Pelita doesn't host lyrics in v1 — use the external link below.",
                    style: PType.sans(
                      size: 13,
                      color: PColors.mute,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                for (final (k, v) in const [
                  ('YouTube', 'youtube.com/watch?v=...'),
                  ('Spotify', 'spotify.com/track/...'),
                ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: pcardDecoration(),
                      child: Row(
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: PColors.creamWarm,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: PIcon.link(color: PColors.ink),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  k,
                                  style: PType.sans(
                                    size: 14,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  v,
                                  style: PType.mono(
                                    size: 10,
                                    color: PColors.mute,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PIcon.chev(color: PColors.mute),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 18),
                Text('SUGGESTED MEDLEY', style: PType.eyebrow()),
                const SizedBox(height: 10),
                const ContentCard(
                  wide: true,
                  type: ContentType.song,
                  title: 'Dalam terang-Mu',
                  author: 'Levi Saputra',
                  theme: 'worship',
                  len: '3:48',
                  ups: 356,
                ),
                const SizedBox(height: 16),
                const Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    PTag('worship'),
                    PTag('hope'),
                    PTag('Indonesian', kind: PTagKind.outline),
                    PTag('Opener · Response', kind: PTagKind.outline),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenAuthorProfile extends StatelessWidget {
  const ScreenAuthorProfile({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Row(
              children: [
                PCircleBtn(
                  child: PIcon.back(color: PColors.ink),
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                const Spacer(),
                PCircleBtn(child: PIcon.more(color: PColors.ink)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 60),
              children: [
                const Center(child: PAvatar(name: 'Pdt Surya', size: 84)),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    'Pdt. Surya Pranata',
                    style: PType.serif(size: 24, weight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 4),
                Center(
                  child: Text(
                    'Gereja Anugerah · Bandung',
                    style: PType.sans(size: 13, color: PColors.mute),
                  ),
                ),
                const SizedBox(height: 14),
                Center(
                  child: SizedBox(
                    width: 280,
                    child: Text(
                      'Writing about the long, quiet middle of faith. Indonesian + English. Loves Romans.',
                      textAlign: TextAlign.center,
                      style: PType.sans(
                        size: 14,
                        color: PColors.ink2,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const PBtn(label: 'Follow'),
                    const SizedBox(width: 8),
                    PBtn(
                      kind: PBtnKind.secondary,
                      child: PIcon.share(color: PColors.ink),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final s in const [
                      ('14', 'sermons'),
                      ('2.3k', 'upvotes'),
                      ('184', 'followers'),
                    ])
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Column(
                          children: [
                            Text(
                              s.$1,
                              style: PType.serif(
                                size: 20,
                                weight: FontWeight.w500,
                              ),
                            ),
                            Text(s.$2.toUpperCase(), style: PType.eyebrow()),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    PChip('Published · 14', active: true),
                    const SizedBox(width: 6),
                    const PChip('Favorites · 38'),
                  ],
                ),
                const SizedBox(height: 14),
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
                  type: ContentType.sermon,
                  title: 'On second chances',
                  author: 'Pdt. Surya',
                  theme: 'forgiveness',
                  len: '20 min',
                  ups: 89,
                ),
                const SizedBox(height: 10),
                const ContentCard(
                  wide: true,
                  type: ContentType.sermon,
                  title: 'The smaller miracle',
                  author: 'Pdt. Surya',
                  theme: 'grace',
                  len: '16 min',
                  ups: 64,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenAddToPlanSheet extends StatelessWidget {
  const ScreenAddToPlanSheet({super.key});
  @override
  Widget build(BuildContext context) {
    final plans = [
      ('Sun May 17 · Perseverance', 'Draft · 4 elements', true),
      ('Sun May 24 · Communion', 'Draft · 3 elements', false),
      ('Wed May 14 · Youth night', 'Draft · 2 elements', false),
    ];
    return Scaffold(
      backgroundColor: PColors.night.withValues(alpha: 0.45),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const Spacer(),
            Container(
              decoration: const BoxDecoration(
                color: PColors.cream,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              padding: const EdgeInsets.only(bottom: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: PColors.borderStrong,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    alignment: Alignment.center,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Add to a plan',
                                style: PType.serif(
                                  size: 22,
                                  weight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Text(
                              'New plan',
                              style: PType.sans(
                                size: 13,
                                weight: FontWeight.w600,
                                color: PColors.flameDeep,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '"Held in his hand" will be placed where it fits the theme.',
                          style: PType.sans(size: 13, color: PColors.mute),
                        ),
                      ],
                    ),
                  ),
                  ...plans.map(
                    (p) => Padding(
                      padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: pcardDecoration(
                          borderColor: p.$3 ? PColors.flame : PColors.border,
                        ).copyWith(borderRadius: BorderRadius.circular(14)),
                        child: Row(
                          children: [
                            Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: p.$3
                                    ? PColors.flame
                                    : Colors.transparent,
                                border: Border.all(
                                  color: p.$3
                                      ? PColors.flame
                                      : PColors.borderStrong,
                                  width: 1.5,
                                ),
                              ),
                              child: p.$3
                                  ? Center(
                                      child: PIcon.check(
                                        size: 14,
                                        color: PColors.white,
                                      ),
                                    )
                                  : null,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.$1,
                                    style: PType.sans(
                                      size: 14,
                                      weight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    p.$2.toUpperCase(),
                                    style: PType.eyebrow(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                    child: PBtn(
                      label: 'Add to selected plan',
                      block: true,
                      onPressed: () => context.pop(),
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

class ScreenReportModal extends StatelessWidget {
  const ScreenReportModal({super.key});
  @override
  Widget build(BuildContext context) {
    final options = [
      ('Heretical', 'Contradicts core Christian teaching'),
      ('Inappropriate', 'Offensive, harmful, or unfit'),
      ('Copyright', "Uses someone else's words without permission"),
      ('Spam', 'Promotional, low-quality, or repetitive'),
      ('Other', 'Tell us more in a note'),
    ];
    return Scaffold(
      backgroundColor: PColors.night.withValues(alpha: 0.55),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            decoration: BoxDecoration(
              color: PColors.cream,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 20, 22, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Report this content',
                        style: PType.serif(size: 22, weight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "What's the concern? We'll review.",
                        style: PType.sans(size: 13, color: PColors.mute),
                      ),
                    ],
                  ),
                ),
                for (var i = 0; i < options.length; i++)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 0, 18, 6),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: pcardDecoration(
                        borderColor: i == 0 ? PColors.flame : PColors.border,
                      ).copyWith(borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: i == 0
                                  ? PColors.flame
                                  : Colors.transparent,
                              border: Border.all(
                                color: i == 0
                                    ? PColors.flame
                                    : PColors.borderStrong,
                                width: 1.5,
                              ),
                            ),
                            child: i == 0
                                ? Center(
                                    child: Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: PColors.white,
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  options[i].$1,
                                  style: PType.sans(
                                    size: 14,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  options[i].$2,
                                  style: PType.sans(
                                    size: 12,
                                    color: PColors.mute,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
                  child: Row(
                    children: [
                      Expanded(
                        child: PBtn(
                          label: 'Cancel',
                          kind: PBtnKind.secondary,
                          block: true,
                          onPressed: () => context.pop(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: PBtn(
                          label: 'Submit report',
                          block: true,
                          onPressed: () => context.pop(),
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
    );
  }
}
