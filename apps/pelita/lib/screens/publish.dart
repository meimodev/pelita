import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../ui/primitives.dart';

class ScreenMyContent extends StatelessWidget {
  const ScreenMyContent({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.publishTab,
            back: false,
            eyebrow: l.draftsAndPublished(4, 11),
            trailing: [
              PCircleBtn(
                bg: PColors.flame,
                child: PIcon.plus(color: PColors.white),
                onTap: () => PSheet.show(
                  context,
                  builder: (_) => const TypePickerSheet(),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: PSpace.gutter),
              children: [
                PChip(l.allCount(15), active: true),
                const SizedBox(width: PSpace.sm - 2),
                PChip(l.chipSermonsCount(8)),
                const SizedBox(width: PSpace.sm - 2),
                PChip(l.chipGamesCount(3)),
                const SizedBox(width: PSpace.sm - 2),
                PChip(l.chipSongsCount(4)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                PSpace.gutter,
                0,
                PSpace.gutter,
                PSpace.tabClear,
              ),
              children: [
                Text(l.drafts, style: PType.eyebrow()),
                const SizedBox(height: PSpace.sm + 2),
                PFadeInRise(
                  child: PListRow(
                    leading: PIconTile(child: PIcon.doc(color: PColors.night)),
                    title: 'When obedience is quiet',
                    sub: 'Sermon · 60% complete · auto-saved 4 min ago',
                    ai: true,
                    trailing: PIcon.chev(color: PColors.mute),
                    onTap: () => context.push('/publish/sermon/editor'),
                  ),
                ),
                const SizedBox(height: PSpace.sm),
                PFadeInRise(
                  delay: PMotion.stagger,
                  child: PListRow(
                    leading: PIconTile(child: PIcon.game(color: PColors.sage)),
                    title: 'The folded paper',
                    sub: 'Game · Outline only · last edited yesterday',
                    trailing: PIcon.chev(color: PColors.mute),
                    onTap: () => context.push('/publish/game'),
                  ),
                ),
                const SizedBox(height: PSpace.xl),
                Text(l.inReviewN(1), style: PType.eyebrow()),
                const SizedBox(height: PSpace.sm + 2),
                PFadeInRise(
                  delay: PMotion.stagger * 2,
                  child: Container(
                    padding: const EdgeInsets.all(PSpace.lg - 2),
                    decoration: pcardDecoration().copyWith(
                      borderRadius: BorderRadius.circular(PRadii.md + 2),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PIconTile(
                          bg: PColors.flameWash,
                          child: PIcon.clock(color: PColors.flameDeep),
                        ),
                        const SizedBox(width: PSpace.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'The smallness of mercy',
                                style: PType.serif(
                                  size: 16,
                                  weight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                'Sermon · Submitted 2 days ago · usually 48–72 hours',
                                style: PType.sans(
                                  size: 12,
                                  color: PColors.mute,
                                ),
                              ),
                              const SizedBox(height: PSpace.sm),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(2),
                                child: PAnimatedValue(
                                  to: 0.66,
                                  duration: const Duration(milliseconds: 900),
                                  builder: (_, v) => LinearProgressIndicator(
                                    value: v,
                                    minHeight: 3,
                                    backgroundColor: PColors.creamWarm,
                                    valueColor: const AlwaysStoppedAnimation(
                                      PColors.flame,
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
                const SizedBox(height: PSpace.xl),
                Row(
                  children: [
                    Expanded(child: Text(l.published, style: PType.eyebrow())),
                    Text(
                      l.sortMostUpvoted,
                      style: PType.sans(size: 12, color: PColors.mute),
                    ),
                  ],
                ),
                const SizedBox(height: PSpace.sm + 2),
                for (final (t, m, d) in const [
                  (
                    'Held in his hand',
                    'Sermon · 428 ↑ · 14 saves · 9 in plans',
                    'Mar 12',
                  ),
                  ('A patient grace', 'Sermon · 38 ↑ · 4 saves', 'Feb 4'),
                  (
                    'On second chances',
                    'Sermon · 89 ↑ · 6 saves · 2 in plans',
                    'Jan 20',
                  ),
                ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: PSpace.sm),
                    child: PListRow(
                      leading: PIconTile(
                        child: PIcon.doc(color: PColors.night),
                      ),
                      title: t,
                      sub: m,
                      subEyebrow: true,
                      serifTitle: false,
                      trailing: Text(
                        d,
                        style: PType.sans(size: 11, color: PColors.mute),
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

class TypePickerSheet extends StatelessWidget {
  const TypePickerSheet({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final types = [
      (
        PIcon.doc,
        l.sermon,
        l.sermonDesc,
        PColors.night,
        '/publish/sermon/start',
      ),
      (PIcon.game, l.game, l.gameDesc, PColors.sage, '/publish/game'),
      (PIcon.note, l.song, l.songDesc, PColors.brick, '/publish/song'),
      (
        PIcon.flame,
        l.prayer,
        l.prayerDesc,
        PColors.flameDeep,
        '/publish/sermon/start',
      ),
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 6, 24, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.whatAreYouPublishing,
                style: PType.serif(size: 24, weight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              Text(
                l.pickAType,
                style: PType.sans(size: 13, color: PColors.mute),
              ),
            ],
          ),
        ),
        for (final t in types)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              PSpace.gutter,
              0,
              PSpace.gutter,
              PSpace.sm,
            ),
            child: PListRow(
              leading: PIconTile(size: 40, child: t.$1(color: t.$4)),
              title: t.$2,
              sub: t.$3,
              serifTitle: false,
              trailing: PIcon.chev(color: PColors.mute),
              onTap: () {
                Navigator.of(context).pop();
                context.push(t.$5);
              },
            ),
          ),
      ],
    );
  }
}

class ScreenSermonStart extends StatefulWidget {
  const ScreenSermonStart({super.key});
  @override
  State<ScreenSermonStart> createState() => _ScreenSermonStartState();
}

class _ScreenSermonStartState extends State<ScreenSermonStart> {
  int sel = 0;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final opts = [
      (PIcon.spark, l.draftWithPelita, l.draftWithPelitaDesc),
      (PIcon.doc, l.writeItMyself, l.writeItMyselfDesc),
      (PIcon.mic, l.recordAndTranscribe, l.recordAndTranscribeDesc),
      (PIcon.link, l.importFromFile, l.importFromFileDesc),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: '',
            back: true,
            large: false,
            onBack: () => smartBack(context, fallback: '/publish'),
            trailing: [
              TextButton(
                onPressed: () {},
                child: Text(
                  l.saveDraft,
                  style: PType.sans(size: 14, color: PColors.mute),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                PSpace.gutter,
                PSpace.sm,
                PSpace.gutter,
                PSpace.tabClear,
              ),
              children: [
                Text(l.step1Of4, style: PType.eyebrow()),
                const SizedBox(height: 6),
                Text(
                  l.howDoYouWantToStart,
                  style: PType.serif(
                    size: 28,
                    weight: FontWeight.w500,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l.youAlwaysOwnFinalText,
                  style: PType.sans(size: 14, color: PColors.ink2, height: 1.5),
                ),
                const SizedBox(height: 24),
                for (var i = 0; i < opts.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: PSpace.sm + 2),
                    child: PListRow(
                      leading: PIconTile(
                        size: 30,
                        bg: PColors.white,
                        child: opts[i].$1(color: PColors.flameDeep),
                      ),
                      title: opts[i].$2,
                      sub: opts[i].$3,
                      serifTitle: false,
                      bgColor: i == sel ? PColors.creamWarm : PColors.white,
                      borderColor: i == sel ? PColors.flame : PColors.border,
                      trailing: Container(
                        margin: const EdgeInsets.only(top: PSpace.xs),
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i == sel ? PColors.flame : Colors.transparent,
                          border: Border.all(
                            color: i == sel
                                ? PColors.flame
                                : PColors.borderStrong,
                            width: 1.5,
                          ),
                        ),
                        child: i == sel
                            ? Center(
                                child: PIcon.check(
                                  size: 14,
                                  color: PColors.white,
                                ),
                              )
                            : null,
                      ),
                      onTap: () => setState(() => sel = i),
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
            child: PBtn(
              label: l.continueBtn,
              block: true,
              onPressed: () => context.push('/publish/sermon/ai'),
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenSermonAIDraft extends StatelessWidget {
  const ScreenSermonAIDraft({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: '',
            back: true,
            large: false,
            onBack: () => smartBack(context, fallback: '/publish'),
            trailing: [
              TextButton(
                onPressed: () {},
                child: Text(
                  l.saveDraft,
                  style: PType.sans(size: 14, color: PColors.mute),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                PSpace.gutter,
                PSpace.sm,
                PSpace.gutter,
                PSpace.tabClear,
              ),
              children: [
                Text(l.step2Of4AIDraft, style: PType.eyebrow()),
                const SizedBox(height: 6),
                Text(
                  l.tellPelitaWhatToPreach,
                  style: PType.serif(
                    size: 24,
                    weight: FontWeight.w500,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: PColors.white,
                    border: Border.all(color: PColors.flame, width: 1.5),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: PColors.flameWash.withValues(alpha: 0.7),
                        blurRadius: 0,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        maxLines: 5,
                        style: PType.sans(size: 15, height: 1.55),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isCollapsed: true,
                        ),
                        controller: TextEditingController(
                          text:
                              'Romans 8:28–30. The image: holding something fragile — a bird, a child\'s drawing — and what it tells us about being held by God. For adults, English, 18 minutes.',
                        ),
                      ),
                      const Divider(color: PColors.border, height: 24),
                      Row(
                        children: [
                          PBtnMini(label: 'Voice', icon: PIcon.mic(size: 12)),
                          const SizedBox(width: 8),
                          const PBtnMini(label: 'Add scripture'),
                          const Spacer(),
                          Text(
                            '146 / 1000',
                            style: PType.sans(size: 11, color: PColors.mute),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(l.tone, style: PType.eyebrow()),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final (t, on) in const [
                      ('Pastoral', true),
                      ('Expository', false),
                      ('Devotional', true),
                      ('Evangelistic', false),
                      ('Conversational', true),
                    ])
                      PChip(
                        t,
                        active: on,
                        icon: on ? PIcon.check(size: 12) : null,
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(l.structure, style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      for (final (i, t, on) in const [
                        (0, '3-point classic', false),
                        (1, 'Image → text → application', true),
                        (2, 'One long arc', false),
                      ])
                        Container(
                          decoration: BoxDecoration(
                            border: i < 2
                                ? const Border(
                                    bottom: BorderSide(color: PColors.border),
                                  )
                                : null,
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: on
                                      ? PColors.flame
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: on
                                        ? PColors.flame
                                        : PColors.borderStrong,
                                    width: 1.5,
                                  ),
                                ),
                                child: on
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
                              Text(
                                t,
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
                ),
                const SizedBox(height: 20),
                PAIPanel(
                  title: l.headsUp,
                  sub: l.pelitasRoleHere,
                  child: Text(
                    l.pelitaDraftDisclaimer,
                    style: PType.sans(
                      size: 13,
                      color: PColors.ink2,
                      height: 1.55,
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
            child: PBtn(
              label: l.draftAStartingPoint,
              block: true,
              icon: PIcon.spark(size: 12, color: PColors.night),
              onPressed: () => context.push('/publish/sermon/editor'),
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenSermonEditor extends StatelessWidget {
  const ScreenSermonEditor({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PFrame(
      child: Column(
        children: [
          PDetailBar(
            onBack: () => smartBack(context, fallback: '/publish'),
            center: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF3F8B5C),
                  ),
                ),
                const SizedBox(width: 5),
                Text(l.saved, style: PType.sans(size: 12, color: PColors.mute)),
              ],
            ),
            trailing: [
              PCircleBtn(child: PIcon.spark(color: PColors.ink)),
              PCircleBtn(child: PIcon.more(color: PColors.ink)),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                PSpace.xl,
                PSpace.sm,
                PSpace.xl,
                PSpace.tabClear,
              ),
              children: [
                Text(
                  'SERMON · DRAFT · 1,842 WORDS · 18 MIN',
                  style: PType.eyebrow(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Held in his hand',
                  style: PType.serif(
                    size: 26,
                    weight: FontWeight.w500,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Subtitle: A meditation on perseverance from Romans 8:28–30.',
                  style: PType.sans(size: 13, color: PColors.mute),
                ),
                const SizedBox(height: 14),
                Text(l.outline, style: PType.eyebrow()),
                const SizedBox(height: 6),
                SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (final (n, t, on) in const [
                        ('1', 'A small grip', true),
                        ('2', 'What Paul says', false),
                        ('3', 'Tuesday morning', false),
                        ('4', 'Closing', false),
                      ]) ...[
                        PChip('$n. $t', active: on),
                        const SizedBox(width: 4),
                      ],
                      PChip(
                        'Add',
                        icon: PIcon.plus(size: 12),
                        color: PColors.flameDeep,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  "I want to start with a small thing you've probably done a hundred times — held something fragile in your hand. A bird that flew into a window. A child's drawing. A grandparent's wedding ring.",
                  style: PType.serif(size: 17, height: 1.6),
                ),
                const SizedBox(height: 12),
                RichText(
                  text: TextSpan(
                    style: PType.serif(size: 17, height: 1.6),
                    children: [
                      const TextSpan(text: 'You know the grip. '),
                      TextSpan(
                        text:
                            'Loose enough not to crush. Firm enough not to drop.',
                        style:
                            PType.serif(
                              size: 17,
                              height: 1.6,
                              color: PColors.ink,
                            ).copyWith(
                              backgroundColor: PColors.flame.withValues(
                                alpha: 0.25,
                              ),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: PColors.white,
                    border: Border.all(color: PColors.flame, width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: PShadows.lg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: PColors.night,
                            ),
                            child: Center(
                              child: PIcon.spark(
                                size: 10,
                                color: PColors.flame,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            l.pelitaRewrite,
                            style: PType.eyebrow(color: PColors.flameDeep),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          PChip(l.simpler),
                          PChip(l.warmer),
                          PChip(l.inBahasa),
                          PChip(l.addScripture),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'That, says Paul, is the grip of God on his people. Not careless. Not crushing. Held.',
                  style: PType.serif(size: 17, height: 1.6),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 28),
            decoration: const BoxDecoration(
              color: PColors.cream,
              border: Border(top: BorderSide(color: PColors.border)),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.push('/publish/sermon/voice'),
                  icon: PIcon.mic(color: PColors.ink),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Text(
                    'B',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Text(
                    'I',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontStyle: FontStyle.italic,
                      fontSize: 18,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: PIcon.doc(color: PColors.ink),
                ),
                const Spacer(),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PBtn(
                          label: 'Pelita',
                          small: true,
                          icon: PIcon.spark(size: 12, color: PColors.night),
                        ),
                        const SizedBox(width: 6),
                        PBtn(
                          label: '${l.preview} →',
                          small: true,
                          kind: PBtnKind.secondary,
                          onPressed: () =>
                              context.push('/publish/sermon/preview'),
                        ),
                      ],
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

class ScreenSermonVoice extends StatelessWidget {
  const ScreenSermonVoice({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: '',
            back: true,
            large: false,
            onBack: () => smartBack(context, fallback: '/publish'),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.voiceModeRecording, style: PType.eyebrow()),
                  const SizedBox(height: 4),
                  Text(
                    l.imListening,
                    style: PType.serif(
                      size: 22,
                      weight: FontWeight.w500,
                      height: 1.1,
                    ),
                  ),
                  const Spacer(),
                  Center(
                    child: Text(
                      '02:47',
                      style: PType.serif(
                        size: 56,
                        weight: FontWeight.w400,
                        color: PColors.flameDeep,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 80,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: List.generate(40, (i) {
                        final h = 6 + (i % 7) * 9.0;
                        return Container(
                          width: 4,
                          height: h,
                          margin: const EdgeInsets.symmetric(horizontal: 1.5),
                          decoration: BoxDecoration(
                            color: i < 28
                                ? PColors.flame
                                : PColors.borderStrong,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: pcardDecoration().copyWith(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l.liveTranscript, style: PType.eyebrow()),
                        const SizedBox(height: 8),
                        RichText(
                          text: TextSpan(
                            style: PType.sans(
                              size: 14,
                              color: PColors.ink2,
                              height: 1.55,
                            ),
                            children: [
                              const TextSpan(
                                text:
                                    "…I want to start with a small thing you've probably done a hundred times — held something fragile in your hand. A bird that flew into a window. A child's drawing. ",
                              ),
                              TextSpan(
                                text: "A grandparent's wedding…",
                                style: PType.sans(
                                  size: 14,
                                  color: PColors.mute,
                                  height: 1.55,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () =>
                            smartBack(context, fallback: '/publish'),
                        child: Text(
                          l.cancel,
                          style: PType.sans(
                            size: 14,
                            weight: FontWeight.w600,
                            color: PColors.mute,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 78,
                        height: 78,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: PColors.flame,
                          border: Border.all(color: PColors.white, width: 4),
                          boxShadow: [
                            BoxShadow(
                              color: PColors.flame.withValues(alpha: 0.4),
                              blurRadius: 30,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Container(
                            width: 22,
                            height: 22,
                            color: PColors.white,
                          ),
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () =>
                            smartBack(context, fallback: '/publish'),
                        child: Text(
                          l.done,
                          style: PType.sans(
                            size: 14,
                            weight: FontWeight.w600,
                            color: PColors.flameDeep,
                          ),
                        ),
                      ),
                    ],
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

class ScreenSermonPreview extends StatelessWidget {
  const ScreenSermonPreview({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: '',
            back: true,
            large: false,
            onBack: () => smartBack(context, fallback: '/publish'),
            trailing: [
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  l.edit,
                  style: PType.sans(
                    size: 14,
                    weight: FontWeight.w600,
                    color: PColors.flameDeep,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
              children: [
                Text(l.preview.toUpperCase(), style: PType.eyebrow()),
                const SizedBox(height: 14),
                Text('SERMON · 18 MINUTES', style: PType.eyebrow()),
                const SizedBox(height: 6),
                Text(
                  'Held in his hand',
                  style: PType.serif(
                    size: 30,
                    weight: FontWeight.w500,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'A meditation on perseverance from Romans 8:28–30.',
                  style: PType.sans(size: 14, color: PColors.ink2),
                ),
                const SizedBox(height: 14),
                const Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    PTag('perseverance'),
                    PTag('hope'),
                    PTag('Adults · Mixed', kind: PTagKind.outline),
                    PTag('English', kind: PTagKind.outline),
                    PTag.ai(),
                  ],
                ),
                const SizedBox(height: 18),
                const Divider(color: PColors.border),
                const SizedBox(height: 12),
                Text(
                  "I want to start with a small thing you've probably done a hundred times — held something fragile in your hand.",
                  style: PType.serif(size: 17, height: 1.55),
                ),
                const SizedBox(height: 12),
                Text(
                  "That, says Paul, is the grip of God on his people.",
                  style: PType.serif(size: 17, height: 1.55),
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
                    label: l.saveDraft,
                    kind: PBtnKind.secondary,
                    block: true,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PBtn(
                    label: l.publish,
                    block: true,
                    onPressed: () => PSheet.showCenter(
                      context,
                      builder: (_) => const PublishDialog(),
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

class PublishDialog extends StatelessWidget {
  const PublishDialog({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.readyToPublish, style: PType.eyebrow()),
                const SizedBox(height: 4),
                Text(
                  'Held in his hand',
                  style: PType.serif(size: 22, weight: FontWeight.w500),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: PColors.creamWarm,
                border: Border.all(color: PColors.flame),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: PColors.flame,
                        ),
                        child: Center(
                          child: PIcon.warn(size: 14, color: PColors.white),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l.oneFlagLightReview,
                          style: PType.eyebrow(color: PColors.flameDeep),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A paragraph in section 3 echoes a published piece by Tim Keller. Pelita can rewrite, you can rewrite, or you can cite — your call.',
                    style: PType.sans(
                      size: 13,
                      color: PColors.ink2,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      const PBtnMini(label: 'View paragraph'),
                      PBtnMini(label: l.rewrite, icon: PIcon.spark(size: 12)),
                      const PBtnMini(label: 'Add citation'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          for (final (lbl, v, i) in [
            (l.visibility, 'Public · open to all', PIcon.globe),
            (l.license, 'Free for any service use · attribution', PIcon.doc),
            (l.coAuthors, 'None', PIcon.users),
          ])
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: pcardDecoration().copyWith(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    i(color: PColors.mute),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(lbl.toUpperCase(), style: PType.eyebrow()),
                          const SizedBox(height: 2),
                          Text(
                            v,
                            style: PType.sans(
                              size: 13,
                              weight: FontWeight.w600,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 1),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: PColors.flame,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: PIcon.check(size: 14, color: PColors.white),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: PType.sans(
                        size: 12,
                        color: PColors.ink2,
                        height: 1.5,
                      ),
                      children: [
                        TextSpan(text: l.markAsAiAssisted),
                        TextSpan(
                          text: l.markAsAiAssistedLabel,
                          style: PType.sans(
                            size: 12,
                            weight: FontWeight.w600,
                            color: PColors.ink2,
                          ),
                        ),
                        TextSpan(text: l.markAsAiAssistedSub),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
            child: Row(
              children: [
                Expanded(
                  child: PBtn(
                    label: l.saveDraft,
                    kind: PBtnKind.secondary,
                    block: true,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PBtn(
                    label: l.publish,
                    block: true,
                    onPressed: () {
                      Navigator.of(context).pop();
                      context.go('/publish');
                    },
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

class ScreenGameEditor extends StatelessWidget {
  const ScreenGameEditor({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PFrame(
      child: Column(
        children: [
          PDetailBar(
            onBack: () => smartBack(context, fallback: '/publish'),
            center: Text(
              l.newGame,
              style: PType.sans(size: 15, weight: FontWeight.w600),
            ),
            trailing: [
              TextButton(
                onPressed: () {},
                child: Text(
                  l.preview,
                  style: PType.sans(
                    size: 14,
                    weight: FontWeight.w600,
                    color: PColors.flameDeep,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                PSpace.xl,
                PSpace.sm,
                PSpace.xl,
                PSpace.tabClear,
              ),
              children: [
                TextField(
                  controller: TextEditingController(text: 'The folded paper'),
                  style: PType.serif(
                    size: 26,
                    weight: FontWeight.w500,
                    height: 1.15,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isCollapsed: true,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'One-line description, e.g. "An origami game about hidden grace."',
                  style: PType.sans(size: 13, color: PColors.mute),
                ),
                const SizedBox(height: 18),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 2.1,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  children: [
                    for (final (l, v, i) in [
                      ('Group size', 'Small · 5–10', PIcon.users),
                      ('Time', '14 min', PIcon.clock),
                      ('Energy', 'Low', PIcon.flame),
                      ('Materials', 'Origami paper', PIcon.note),
                    ])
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
                                i(color: PColors.mute, size: 14),
                                const SizedBox(width: 6),
                                Text(l.toUpperCase(), style: PType.eyebrow()),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              v,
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
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Text(l.howToPlaySection, style: PType.eyebrow()),
                    ),
                    PBtnMini(label: l.addStep, icon: PIcon.plus(size: 12)),
                  ],
                ),
                const SizedBox(height: 8),
                for (var i = 0; i < 3; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: pcardDecoration().copyWith(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PIcon.drag(color: PColors.mute),
                          const SizedBox(width: 8),
                          Container(
                            width: 22,
                            height: 22,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: PColors.night,
                            ),
                            child: Text(
                              '${i + 1}',
                              style: PType.sans(
                                size: 11,
                                weight: FontWeight.w600,
                                color: PColors.flame,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              [
                                'Give each person an origami square. Ask them to fold a small thing — a boat, a bird, anything.',
                                "Once everyone's done, pass your folded paper to the person on your right.",
                                'Take turns sharing: what does the folded paper remind you of?',
                              ][i],
                              style: PType.sans(size: 14, height: 1.45),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                Text(l.debriefPrompt, style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'What did the act of folding teach you about working with what you\'ve been given?',
                    style: PType.sans(size: 14, height: 1.5),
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

class ScreenSongForm extends StatelessWidget {
  const ScreenSongForm({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final rows = [
      ('Title', 'Pelita kaki ku', true),
      ('Writer / arranger', 'Ayu Wijaya', false),
      ('Scripture', 'Psalm 119:105', false),
      ('Language', 'Indonesian', false),
      ('Key', 'G', false),
      ('Tempo', 'Reflective · 68 BPM', false),
      ('Length', '4:12', false),
    ];
    return PFrame(
      child: Column(
        children: [
          PDetailBar(
            onBack: () => smartBack(context, fallback: '/publish'),
            center: Text(
              l.newSong,
              style: PType.sans(size: 15, weight: FontWeight.w600),
            ),
            trailing: [
              TextButton(
                onPressed: () {},
                child: Text(
                  l.publish,
                  style: PType.sans(
                    size: 14,
                    weight: FontWeight.w600,
                    color: PColors.flameDeep,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                PSpace.gutter,
                PSpace.md,
                PSpace.gutter,
                PSpace.tabClear,
              ),
              children: [
                Container(
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      for (var i = 0; i < rows.length; i++)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            border: i < rows.length - 1
                                ? const Border(
                                    bottom: BorderSide(color: PColors.border),
                                  )
                                : null,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 96,
                                child: Text(
                                  rows[i].$1.toUpperCase(),
                                  style: PType.eyebrow(),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  rows[i].$2,
                                  style: PType.sans(
                                    size: 14,
                                    weight: rows[i].$3
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Text(l.externalLinks, style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: PColors.creamWarm,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "Pelita doesn't host lyrics or audio — point to where listeners can hear it.",
                    style: PType.sans(
                      size: 12,
                      color: PColors.ink2,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                for (final (l, v) in const [
                  ('YouTube', 'https://youtube.com/...'),
                  ('Spotify', 'Add link'),
                ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: pcardDecoration().copyWith(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          PIcon.link(color: PColors.mute),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l,
                                  style: PType.sans(
                                    size: 13,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  v,
                                  style: PType.mono(
                                    size: 11,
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
                Text(l.themes, style: PType.eyebrow()),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    const PTag('worship'),
                    const PTag('hope'),
                    PChip(
                      l.addTheme,
                      icon: PIcon.plus(size: 12),
                      color: PColors.flameDeep,
                    ),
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
