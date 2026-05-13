import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../ui/primitives.dart';

class ScreenPlansList extends StatelessWidget {
  const ScreenPlansList({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: 'Plans',
            back: false,
            eyebrow: 'Sunday in 2 days',
            trailing: [
              PCircleBtn(
                bg: PColors.flame,
                child: PIcon.plus(color: PColors.white),
                onTap: () => context.push('/plans/new'),
              ),
            ],
          ),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: const [
                PChip('Upcoming · 3', active: true),
                SizedBox(width: 6),
                PChip('Shared · 2'),
                SizedBox(width: 6),
                PChip('Past · 12'),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: [
                PlanCard(
                  date: 'Sun May 17 · 09:00',
                  theme: 'Held in his hand — perseverance',
                  status: PlanStatus.draft,
                  n: '4',
                  dur: '28 min',
                  shared: true,
                  onTap: () => context.push('/plans/editor'),
                ),
                const SizedBox(height: 10),
                PlanCard(
                  date: 'Wed May 14 · 19:00',
                  theme: 'Youth night — identity in Christ',
                  status: PlanStatus.ready,
                  n: '3',
                  dur: '22 min',
                  onTap: () => context.push('/plans/editor'),
                ),
                const SizedBox(height: 10),
                PlanCard(
                  date: 'Sun May 24 · 09:00',
                  theme: 'Communion service',
                  status: PlanStatus.draft,
                  n: '3',
                  dur: '18 min',
                  onTap: () => context.push('/plans/editor'),
                ),
                const SizedBox(height: 24),
                Text('RECURRING TEMPLATE', style: PType.eyebrow()),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: PColors.creamWarm,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: PColors.borderStrong),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: PColors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: PIcon.refresh(color: PColors.flameDeep),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sunday 9am main service',
                              style: PType.sans(
                                size: 14,
                                weight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Auto-creates Tue morning · 5 used',
                              style: PType.sans(size: 12, color: PColors.mute),
                            ),
                          ],
                        ),
                      ),
                      PIcon.chev(color: PColors.mute),
                    ],
                  ),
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

class ScreenNewPlanSetup extends StatelessWidget {
  const ScreenNewPlanSetup({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          PNav(title: 'New plan', eyebrow: 'Step 1 of 2'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 100),
              children: [
                Text(
                  'Tell us what this service is for. Pelita will draft a starter plan — you stay in control.',
                  style: PType.sans(size: 14, color: PColors.ink2, height: 1.5),
                ),
                const SizedBox(height: 22),
                Text('WHEN', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      _SettingRow(
                        icon: PIcon.cal(color: PColors.mute),
                        label: 'Date',
                        value: 'Sun, May 17',
                      ),
                      const Divider(height: 1, color: PColors.border),
                      _SettingRow(
                        icon: PIcon.clock(color: PColors.mute),
                        label: 'Start',
                        value: '9:00 AM',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text('THEME OR SERMON TOPIC', style: PType.eyebrow()),
                const SizedBox(height: 8),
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
                      Text(
                        'perseverance in the long middle of faith',
                        style: PType.sans(size: 16, weight: FontWeight.w500),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '4 THEMES DETECTED',
                              style: PType.eyebrow(),
                            ),
                          ),
                          const PTag('perseverance'),
                          const SizedBox(width: 4),
                          const PTag('hope'),
                          const SizedBox(width: 4),
                          const PTag('+2'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: _DropdownCard(label: 'AUDIENCE', value: 'Adults'),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _DropdownCard(label: 'LENGTH', value: '30 min'),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text('INCLUDE', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final (label, on) in const [
                      ('Opening', true),
                      ('Song', true),
                      ('Sermon', true),
                      ('Game', true),
                      ('Communion', false),
                      ('Closing prayer', true),
                    ])
                      PChip(
                        label,
                        active: on,
                        icon: on ? PIcon.check(size: 12) : null,
                      ),
                  ],
                ),
                const SizedBox(height: 22),
                Text('LANGUAGE', style: PType.eyebrow()),
                const SizedBox(height: 8),
                _DropdownCard(label: '', value: 'English'),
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
                    label: 'Start blank',
                    kind: PBtnKind.secondary,
                    block: true,
                    onPressed: () => context.push('/plans/editor'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PBtn(
                    label: 'Draft with Pelita',
                    block: true,
                    icon: PIcon.spark(size: 12, color: PColors.night),
                    onPressed: () => context.push('/plans/new/thinking'),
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

class _SettingRow extends StatelessWidget {
  final Widget icon;
  final String label;
  final String value;
  const _SettingRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: PType.sans(size: 14))),
          Text(value, style: PType.sans(size: 14, weight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _DropdownCard extends StatelessWidget {
  final String label;
  final String value;
  const _DropdownCard({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Text(label, style: PType.eyebrow()),
          const SizedBox(height: 8),
        ],
        Container(
          padding: const EdgeInsets.all(12),
          decoration: pcardDecoration().copyWith(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  style: PType.sans(size: 14, weight: FontWeight.w600),
                ),
              ),
              PIcon.chevDown(color: PColors.mute),
            ],
          ),
        ),
      ],
    );
  }
}

class ScreenAIThinking extends ConsumerStatefulWidget {
  const ScreenAIThinking({super.key});
  @override
  ConsumerState<ScreenAIThinking> createState() => _ScreenAIThinkingState();
}

class _ScreenAIThinkingState extends ConsumerState<ScreenAIThinking>
    with SingleTickerProviderStateMixin {
  Timer? _t;
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    ref.read(aiThinkingProvider.notifier).reset();
    _t = Timer.periodic(const Duration(milliseconds: 700), (timer) {
      final n = ref.read(aiThinkingProvider).doneStepCount;
      if (n >= 5) {
        timer.cancel();
        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted) context.go('/plans/new/proposal');
        });
      } else {
        ref.read(aiThinkingProvider.notifier).advance();
      }
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final steps = [
      'Reading your theme',
      'Choosing service shape',
      'Matching content from the library',
      'Balancing tone and pacing',
      'Composing rationale',
    ];
    final done = ref.watch(aiThinkingProvider).doneStepCount;
    return PFrame(
      child: Column(
        children: [
          PNav(title: '', back: true, large: false),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const Spacer(),
                  AnimatedBuilder(
                    animation: _pulse,
                    builder: (_, _) => Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 124,
                          height: 124,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: PColors.flameSoft.withValues(
                                alpha: 0.35 * (1 - _pulse.value),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 108,
                          height: 108,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: PColors.flameSoft.withValues(alpha: 0.7),
                              width: 2,
                            ),
                          ),
                        ),
                        Container(
                          width: 96,
                          height: 96,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: PColors.night,
                          ),
                          child: const Center(child: PelitaMark(size: 56)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Drafting your service…',
                    style: PType.serif(size: 26, weight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 280,
                    child: Text(
                      "This usually takes 10–15 seconds. You'll be able to swap anything Pelita picks.",
                      textAlign: TextAlign.center,
                      style: PType.sans(
                        size: 14,
                        color: PColors.ink2,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: 280,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0; i < steps.length; i++)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Opacity(
                              opacity: i < done ? 1 : 0.45,
                              child: Row(
                                children: [
                                  Container(
                                    width: 18,
                                    height: 18,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: i < done
                                          ? PColors.flame
                                          : Colors.transparent,
                                      border: i < done
                                          ? null
                                          : Border.all(
                                              color: PColors.borderStrong,
                                              width: 1.5,
                                            ),
                                    ),
                                    child: i < done
                                        ? Center(
                                            child: PIcon.check(
                                              size: 12,
                                              color: PColors.white,
                                            ),
                                          )
                                        : null,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    steps[i],
                                    style: PType.sans(
                                      size: 14,
                                      color: i < done
                                          ? PColors.ink
                                          : PColors.mute,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => context.pop(),
                    child: Text(
                      'Cancel',
                      style: PType.sans(
                        size: 13,
                        weight: FontWeight.w600,
                        color: PColors.mute,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenStarterProposal extends StatelessWidget {
  const ScreenStarterProposal({super.key});
  @override
  Widget build(BuildContext context) {
    final elements = [
      (
        1,
        'song',
        'Opening song',
        'Pelita kaki ku',
        '4 min · Ayu Wijaya · Key of G',
        true,
        false,
      ),
      (
        2,
        'game',
        'Group game',
        'Mountain or molehill?',
        '12 min · Medium energy · Adults',
        true,
        false,
      ),
      (
        3,
        'sermon',
        'Sermon',
        'Held in his hand',
        '18 min · Pdt. Surya · Romans 8',
        false,
        true,
      ),
      (
        4,
        'prayer',
        'Closing prayer',
        'A blessing to take home',
        '2 min · Pelita-drafted',
        true,
        false,
      ),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: '',
            back: true,
            large: false,
            trailing: [PCircleBtn(child: PIcon.more(color: PColors.ink))],
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("PELITA'S DRAFT", style: PType.eyebrow()),
                      const SizedBox(height: 4),
                      Text(
                        'Held in his hand —\nperseverance',
                        style: PType.serif(
                          size: 28,
                          weight: FontWeight.w500,
                          height: 1.05,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          PIcon.cal(color: PColors.mute, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            'Sun May 17 · 9 AM',
                            style: PType.sans(size: 13, color: PColors.mute),
                          ),
                          const SizedBox(width: 12),
                          PIcon.clock(color: PColors.mute, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            '~28 min',
                            style: PType.sans(size: 13, color: PColors.mute),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: PAIPanel(
                    title: 'Why these picks',
                    sub: 'Edit, regenerate, or swap anything below.',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'For a 30-minute service on perseverance, I opened with a quiet song to lower the room\'s pulse, then a short game that puts "small worries" in the group\'s hands — a tactile lead-in to a sermon about being held. Closing prayer mirrors the song\'s key.',
                          style: PType.serif(
                            size: 15,
                            height: 1.55,
                            weight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            PBtnMini(
                              label: 'Regenerate',
                              icon: PIcon.refresh(size: 12),
                            ),
                            const SizedBox(width: 8),
                            PBtnMini(
                              label: 'Tell Pelita what to change',
                              icon: PIcon.spark(size: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ...elements.map((e) {
                  Color toneFor(String t) {
                    switch (t) {
                      case 'song':
                        return PColors.brick;
                      case 'game':
                        return PColors.sage;
                      case 'sermon':
                        return PColors.night;
                      default:
                        return PColors.flameDeep;
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: pcardDecoration().copyWith(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: PColors.creamWarm,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: switch (e.$2) {
                                'song' => PIcon.note(color: toneFor(e.$2)),
                                'game' => PIcon.game(color: toneFor(e.$2)),
                                'sermon' => PIcon.doc(color: toneFor(e.$2)),
                                _ => PIcon.flame(color: toneFor(e.$2)),
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '${e.$1} · ${e.$3.toUpperCase()}',
                                      style: PType.eyebrow(),
                                    ),
                                    if (e.$6) ...[
                                      const SizedBox(width: 6),
                                      const PTag.ai(),
                                    ],
                                    if (e.$7) ...[
                                      const SizedBox(width: 6),
                                      Text(
                                        '· Pinned',
                                        style: PType.sans(
                                          size: 10,
                                          weight: FontWeight.w600,
                                          color: PColors.flameDeep,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  e.$4,
                                  style: PType.serif(
                                    size: 17,
                                    weight: FontWeight.w500,
                                    height: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  e.$5,
                                  style: PType.sans(
                                    size: 12,
                                    color: PColors.mute,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    PBtnMini(
                                      label: 'Swap',
                                      icon: PIcon.swap(size: 12),
                                      onPressed: () =>
                                          context.push('/plans/swap'),
                                    ),
                                    const SizedBox(width: 6),
                                    PBtnMini(
                                      label: 'Regenerate',
                                      icon: PIcon.refresh(size: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: PColors.borderStrong,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          PIcon.plus(size: 16, color: PColors.flameDeep),
                          const SizedBox(width: 6),
                          Text(
                            'Add element',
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
                ),
                const SizedBox(height: 100),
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
                    label: 'Discard',
                    kind: PBtnKind.secondary,
                    block: true,
                    onPressed: () => context.pop(),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PBtn(
                    label: 'Keep & open',
                    block: true,
                    onPressed: () => context.go('/plans/editor'),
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

class ScreenSwapSheet extends StatefulWidget {
  const ScreenSwapSheet({super.key});
  @override
  State<ScreenSwapSheet> createState() => _ScreenSwapSheetState();
}

class _ScreenSwapSheetState extends State<ScreenSwapSheet> {
  int selected = 1;
  @override
  Widget build(BuildContext context) {
    final options = [
      (
        'Two stones, one promise',
        'Bryan Ng',
        '10 min · Low energy · No materials',
        'Same theme, calmer energy',
      ),
      (
        'Whispers across the room',
        'Ruth Halim',
        '8 min · Medium energy · Paper',
        'Best fit — community + perseverance',
      ),
      (
        'The folded paper',
        'Linda Pong',
        '14 min · Low energy · Origami',
        'Tactile, but might run long',
      ),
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
                  Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: PColors.borderStrong,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 6, 24, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('SWAP ELEMENT · 2', style: PType.eyebrow()),
                        const SizedBox(height: 4),
                        Text(
                          'Pick a different game',
                          style: PType.serif(size: 22, weight: FontWeight.w500),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Currently: Mountain or molehill?',
                          style: PType.sans(size: 13, color: PColors.mute),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 30,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      children: const [
                        PChip('Same theme', active: true),
                        SizedBox(width: 6),
                        PChip('12 min'),
                        SizedBox(width: 6),
                        PChip('Adults'),
                        SizedBox(width: 6),
                        PChip('Medium energy'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (var i = 0; i < options.length; i++)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
                      child: InkWell(
                        onTap: () => setState(() => selected = i),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration:
                              pcardDecoration(
                                borderColor: i == selected
                                    ? PColors.flame
                                    : PColors.border,
                              ).copyWith(
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: i == selected
                                    ? [
                                        BoxShadow(
                                          color: PColors.flameWash.withValues(
                                            alpha: 0.7,
                                          ),
                                          blurRadius: 0,
                                          spreadRadius: 4,
                                        ),
                                      ]
                                    : PShadows.sm,
                              ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: PColors.creamWarm,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: PIcon.game(color: PColors.sage),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      options[i].$1,
                                      style: PType.serif(
                                        size: 16,
                                        weight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      '${options[i].$2} · ${options[i].$3}',
                                      style: PType.sans(
                                        size: 12,
                                        color: PColors.mute,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        PIcon.spark(
                                          size: 11,
                                          color: PColors.flameDeep,
                                        ),
                                        const SizedBox(width: 4),
                                        Flexible(
                                          child: Text(
                                            options[i].$4,
                                            style: PType.sans(
                                              size: 11,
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
                              Container(
                                margin: const EdgeInsets.only(top: 2),
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: i == selected
                                      ? PColors.flame
                                      : Colors.transparent,
                                  border: i == selected
                                      ? null
                                      : Border.all(
                                          color: PColors.borderStrong,
                                          width: 1.5,
                                        ),
                                ),
                                child: i == selected
                                    ? Center(
                                        child: PIcon.check(
                                          size: 14,
                                          color: PColors.white,
                                        ),
                                      )
                                    : null,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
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
                        const SizedBox(width: 8),
                        Expanded(
                          child: PBtn(
                            label: 'Swap',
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
          ],
        ),
      ),
    );
  }
}

class ScreenPlanEditor extends ConsumerWidget {
  const ScreenPlanEditor({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final elements = ref.watch(planElementsProvider);
    return PFrame(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
            child: Row(
              children: [
                PCircleBtn(
                  child: PIcon.back(color: PColors.ink),
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF3F8B5C),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Saved 2s ago',
                        style: PType.sans(size: 12, color: PColors.mute),
                      ),
                    ],
                  ),
                ),
                PCircleBtn(
                  child: PIcon.share(color: PColors.ink),
                  onTap: () => context.push('/plans/share'),
                ),
                PCircleBtn(child: PIcon.more(color: PColors.ink)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SUN MAY 17 · 09:00 · DRAFT',
                        style: PType.eyebrow(),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Held in his hand —\nperseverance',
                        style: PType.serif(
                          size: 28,
                          weight: FontWeight.w500,
                          height: 1.08,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          PIcon.clock(color: PColors.mute, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            '28 min',
                            style: PType.sans(size: 12, color: PColors.mute),
                          ),
                          const SizedBox(width: 14),
                          PIcon.users(color: PColors.mute, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            'Adults',
                            style: PType.sans(size: 12, color: PColors.mute),
                          ),
                          const Spacer(),
                          Text(
                            '3 collaborators',
                            style: PType.sans(size: 12, color: PColors.mute),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Row(
                    children: [
                      PBtnMini(
                        label: 'Reorder',
                        icon: PIcon.drag(size: 14),
                        onPressed: () => context.push('/plans/editor/reorder'),
                      ),
                      const SizedBox(width: 8),
                      PBtnMini(label: 'Add', icon: PIcon.plus(size: 12)),
                      const SizedBox(width: 8),
                      PBtnMini(
                        label: 'Ask Pelita',
                        icon: PIcon.spark(size: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('RUN SHEET', style: PType.eyebrow()),
                      const SizedBox(height: 10),
                      for (var i = 0; i < elements.length; i++)
                        _TimelineRow(
                          element: elements[i],
                          last: i == elements.length - 1,
                          onTap: () => context.push('/plans/editor/element'),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 110),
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
                    label: 'Preview',
                    kind: PBtnKind.secondary,
                    block: true,
                    onPressed: () => context.push('/publish/sermon/preview'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PBtn(
                    label: 'Finalize',
                    block: true,
                    onPressed: () => context.push('/plans/finalize'),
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

class _TimelineRow extends StatelessWidget {
  final PlanElement element;
  final bool last;
  final VoidCallback? onTap;
  const _TimelineRow({required this.element, this.last = false, this.onTap});
  @override
  Widget build(BuildContext context) {
    final tone = switch (element.type) {
      'song' => PColors.brick,
      'game' => PColors.sage,
      'sermon' => PColors.night,
      _ => PColors.flameDeep,
    };
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 50,
            child: Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    element.time,
                    style: PType.mono(
                      size: 11,
                      weight: FontWeight.w600,
                      color: PColors.ink,
                    ),
                  ),
                  Text(element.dur.toUpperCase(), style: PType.eyebrow()),
                ],
              ),
            ),
          ),
          SizedBox(
            width: 18,
            child: Stack(
              children: [
                if (!last)
                  Positioned(
                    top: 22,
                    bottom: 0,
                    left: 8,
                    child: Container(width: 2, color: PColors.borderStrong),
                  ),
                Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Center(
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: PColors.cream,
                        border: Border.all(color: PColors.flame, width: 2),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 4, top: 8, bottom: 16),
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          switch (element.type) {
                            'song' => PIcon.note(color: tone, size: 16),
                            'game' => PIcon.game(color: tone, size: 16),
                            'sermon' => PIcon.doc(color: tone, size: 16),
                            _ => PIcon.flame(color: tone, size: 16),
                          },
                          const SizedBox(width: 6),
                          Text(
                            element.type.toUpperCase(),
                            style: PType.mono(
                              size: 10,
                              weight: FontWeight.w700,
                              color: tone,
                              letterSpacing: 0.12,
                            ),
                          ),
                          if (element.ai) ...[
                            const SizedBox(width: 6),
                            const PTag.ai(),
                          ],
                          if (element.swapped) ...[
                            const SizedBox(width: 6),
                            Text(
                              '· Swapped',
                              style: PType.sans(
                                size: 10,
                                weight: FontWeight.w600,
                                color: PColors.flameDeep,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        element.title,
                        style: PType.serif(
                          size: 17,
                          weight: FontWeight.w500,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        element.sub,
                        style: PType.sans(size: 12, color: PColors.mute),
                      ),
                      if (element.missing != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: PColors.flameWash,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                PIcon.warn(size: 12, color: PColors.flameDeep),
                                const SizedBox(width: 4),
                                Text(
                                  element.missing!,
                                  style: PType.sans(
                                    size: 11,
                                    weight: FontWeight.w600,
                                    color: PColors.flameDeep,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenElementEditor extends StatelessWidget {
  const ScreenElementEditor({super.key});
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
                Expanded(
                  child: Center(
                    child: Text(
                      'Edit element',
                      style: PType.sans(size: 15, weight: FontWeight.w600),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(
                    'Done',
                    style: PType.sans(
                      size: 14,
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
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 100),
              children: [
                Text('ELEMENT 3 · SERMON · 09:16', style: PType.eyebrow()),
                const SizedBox(height: 4),
                Text(
                  'Held in his hand',
                  style: PType.serif(
                    size: 24,
                    weight: FontWeight.w500,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 18),
                Text('SPEAKER NOTES', style: PType.eyebrow()),
                const SizedBox(height: 8),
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
                        maxLines: 6,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isCollapsed: true,
                        ),
                        style: PType.sans(size: 15, height: 1.55),
                        controller: TextEditingController(
                          text:
                              'Open with the bird-in-hand image. Pause. Then: "this, says Paul, is the grip of God on his people." Slow.',
                        ),
                      ),
                      const Divider(color: PColors.border, height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'AUTO-SAVED · 2S AGO',
                              style: PType.eyebrow(),
                            ),
                          ),
                          PBtnMini(label: 'Dictate', icon: PIcon.mic(size: 12)),
                          const SizedBox(width: 6),
                          PBtnMini(
                            label: 'Tidy with Pelita',
                            icon: PIcon.spark(size: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text('LINKED SERMON', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: PColors.creamWarm,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(child: PIcon.doc(color: PColors.night)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Held in his hand',
                              style: PType.sans(
                                size: 14,
                                weight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Pdt. Surya · 18 min',
                              style: PType.sans(size: 12, color: PColors.mute),
                            ),
                          ],
                        ),
                      ),
                      PBtnMini(label: 'Change', icon: PIcon.swap(size: 12)),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text('LENGTH IN SERVICE', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Target: 18 min',
                              style: PType.sans(size: 13, color: PColors.mute),
                            ),
                          ),
                          Text(
                            '18:00',
                            style: PType.serif(
                              size: 22,
                              weight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: PColors.flame,
                          inactiveTrackColor: PColors.creamWarm,
                          thumbColor: PColors.white,
                          overlayColor: PColors.flameWash,
                          trackHeight: 4,
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 8,
                          ),
                        ),
                        child: Slider(value: 0.6, onChanged: (_) {}),
                      ),
                      Row(
                        children: [
                          Text(
                            '5 min',
                            style: PType.sans(size: 11, color: PColors.mute),
                          ),
                          const Spacer(),
                          Text(
                            '30 min',
                            style: PType.sans(size: 11, color: PColors.mute),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      PIcon.flag(color: PColors.mute),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Private notes',
                              style: PType.sans(
                                size: 14,
                                weight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Only collaborators on this plan can see these.',
                              style: PType.sans(size: 12, color: PColors.mute),
                            ),
                          ],
                        ),
                      ),
                      _Toggle(value: true),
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

class _Toggle extends StatefulWidget {
  final bool value;
  const _Toggle({required this.value});
  @override
  State<_Toggle> createState() => _ToggleState();
}

class _ToggleState extends State<_Toggle> {
  late bool v = widget.value;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => v = !v),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 44,
        height: 26,
        decoration: BoxDecoration(
          color: v ? PColors.flame : PColors.borderStrong,
          borderRadius: BorderRadius.circular(999),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 150),
          alignment: v ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.all(2),
            width: 22,
            height: 22,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: PColors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class ScreenReorderMode extends ConsumerStatefulWidget {
  const ScreenReorderMode({super.key});
  @override
  ConsumerState<ScreenReorderMode> createState() => _ScreenReorderModeState();
}

class _ScreenReorderModeState extends ConsumerState<ScreenReorderMode> {
  @override
  Widget build(BuildContext context) {
    final elements = ref.watch(planElementsProvider);
    return PFrame(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Row(
              children: [
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(
                    'Cancel',
                    style: PType.sans(
                      size: 15,
                      weight: FontWeight.w600,
                      color: PColors.ink2,
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      'Reorder',
                      style: PType.sans(size: 15, weight: FontWeight.w600),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(
                    'Done',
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
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
            child: Text(
              'Drag to reorder. Pelita will recompute timings.',
              style: PType.sans(size: 13, color: PColors.mute),
            ),
          ),
          Expanded(
            child: ReorderableListView(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              proxyDecorator: (child, _, _) => Material(
                color: Colors.transparent,
                elevation: 12,
                shadowColor: PColors.night.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(14),
                child: child,
              ),
              onReorder: (o, n) =>
                  ref.read(planElementsProvider.notifier).reorder(o, n),
              children: [
                for (final e in elements)
                  Padding(
                    key: ValueKey(e.title),
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: pcardDecoration().copyWith(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          PIcon.drag(color: PColors.mute),
                          const SizedBox(width: 10),
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: PColors.creamWarm,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: switch (e.type) {
                                'song' => PIcon.note(
                                  color: PColors.night,
                                  size: 14,
                                ),
                                'game' => PIcon.game(
                                  color: PColors.night,
                                  size: 14,
                                ),
                                'sermon' => PIcon.doc(
                                  color: PColors.night,
                                  size: 14,
                                ),
                                _ => PIcon.flame(
                                  color: PColors.night,
                                  size: 14,
                                ),
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e.title,
                                  style: PType.sans(
                                    size: 14,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  e.dur.toUpperCase(),
                                  style: PType.eyebrow(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: PColors.creamWarm,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: PColors.borderStrong),
              ),
              child: RichText(
                text: TextSpan(
                  style: PType.sans(size: 12, color: PColors.ink2, height: 1.5),
                  children: [
                    TextSpan(
                      text: 'Pelita note: ',
                      style: PType.sans(
                        size: 12,
                        weight: FontWeight.w600,
                        color: PColors.ink2,
                      ),
                    ),
                    const TextSpan(
                      text:
                          'Moving the sermon to slot 2 leaves the closing prayer doing a lot of emotional work. Consider keeping a song after the sermon.',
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

class ScreenShareDialog extends StatelessWidget {
  const ScreenShareDialog({super.key});
  @override
  Widget build(BuildContext context) {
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
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: PColors.borderStrong,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 6, 24, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Share this plan',
                          style: PType.serif(size: 22, weight: FontWeight.w500),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Invite collaborators or copy a read-only link.',
                          style: PType.sans(size: 13, color: PColors.mute),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: pcardDecoration().copyWith(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: PColors.creamWarm,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const PAvatar(name: 'Maya Chen', size: 18),
                                const SizedBox(width: 6),
                                Text(
                                  'maya@grace.id',
                                  style: PType.sans(size: 12),
                                ),
                                const SizedBox(width: 4),
                                PIcon.close(size: 12, color: PColors.mute),
                              ],
                            ),
                          ),
                          Text(
                            'Add by email…',
                            style: PType.sans(size: 14, color: PColors.mute),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
                    child: Container(
                      decoration: pcardDecoration().copyWith(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          for (final (i, t, s, on) in const [
                            (0, 'Editor', 'Can edit anything', true),
                            (1, 'Viewer', 'Read-only', false),
                          ])
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                border: i == 0
                                    ? const Border(
                                        bottom: BorderSide(
                                          color: PColors.border,
                                        ),
                                      )
                                    : null,
                              ),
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
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          t,
                                          style: PType.sans(
                                            size: 14,
                                            weight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          s,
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
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),
                    child: Text('ALREADY ON THIS PLAN', style: PType.eyebrow()),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
                    child: Container(
                      decoration: pcardDecoration().copyWith(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          for (final (i, n, e, r, t) in const [
                            (
                              0,
                              'Eli (you)',
                              'eli@pelita.app',
                              'Owner',
                              PAvatarTone.flame,
                            ),
                            (
                              1,
                              'Bryan Ng',
                              'bryan@grace.id',
                              'Editor',
                              PAvatarTone.night,
                            ),
                            (
                              2,
                              'Ruth Halim',
                              'ruth@grace.id',
                              'Editor',
                              PAvatarTone.sage,
                            ),
                          ])
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                border: i < 2
                                    ? const Border(
                                        bottom: BorderSide(
                                          color: PColors.border,
                                        ),
                                      )
                                    : null,
                              ),
                              child: Row(
                                children: [
                                  PAvatar(name: n, size: 28, tone: t),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          n,
                                          style: PType.sans(
                                            size: 13,
                                            weight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          e,
                                          style: PType.sans(
                                            size: 11,
                                            color: PColors.mute,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(r.toUpperCase(), style: PType.eyebrow()),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: PColors.creamWarm,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'pelita.app/p/h7q9-mxre',
                              style: PType.mono(size: 12, color: PColors.mute),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        PBtn(
                          label: 'Copy',
                          kind: PBtnKind.secondary,
                          icon: PIcon.link(size: 14),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
                    child: PBtn(
                      label: 'Send invite',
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

class ScreenFinalize extends StatelessWidget {
  const ScreenFinalize({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          PNav(title: 'Finalize plan', eyebrow: 'Last check before Sunday'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 100),
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: PColors.sageWash,
                        ),
                        child: Center(
                          child: PIcon.check(color: PColors.sageDeep),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ready to finalize',
                              style: PType.sans(
                                size: 14,
                                weight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '4 elements · 28 min · all assigned',
                              style: PType.sans(size: 12, color: PColors.mute),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text('WHAT THIS WILL DO', style: PType.eyebrow()),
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
                        'Lock the run sheet so no one accidentally edits during service.',
                        'Send a final reminder to 3 collaborators tomorrow at 8 AM.',
                        'Make a read-only printable handout.',
                        'Enable Live mode for Sunday.',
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
                                    height: 1.6,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                PAIPanel(
                  title: "Pelita's last look",
                  sub: 'Two small things to consider.',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "The closing prayer is short relative to the sermon's emotional weight. You may want a 30-second silence before the prayer — added below as an optional element.",
                        style: PType.sans(
                          size: 13,
                          color: PColors.ink2,
                          height: 1.55,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: PColors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 26,
                              height: 26,
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: PColors.creamWarm,
                              ),
                              child: Text(
                                '+',
                                style: PType.sans(
                                  size: 14,
                                  weight: FontWeight.w600,
                                  color: PColors.flameDeep,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: PType.sans(size: 13),
                                  children: [
                                    TextSpan(
                                      text: 'Insert 30s silence',
                                      style: PType.sans(
                                        size: 13,
                                        weight: FontWeight.w600,
                                      ),
                                    ),
                                    const TextSpan(
                                      text: ' · before closing prayer',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const PBtnMini(label: 'Add'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: PColors.creamWarm,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: PColors.border),
                  ),
                  child: Row(
                    children: [
                      PIcon.bell(color: PColors.flameDeep),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Remind collaborators',
                              style: PType.sans(
                                size: 13,
                                weight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Saturday 8 AM · email + push',
                              style: PType.sans(size: 11, color: PColors.mute),
                            ),
                          ],
                        ),
                      ),
                      _Toggle(value: true),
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
                  child: PBtn(
                    label: 'Keep editing',
                    kind: PBtnKind.secondary,
                    block: true,
                    onPressed: () => context.pop(),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PBtn(
                    label: 'Finalize',
                    block: true,
                    onPressed: () => context.push('/plans/live'),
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

class ScreenLiveMode extends ConsumerStatefulWidget {
  const ScreenLiveMode({super.key});
  @override
  ConsumerState<ScreenLiveMode> createState() => _ScreenLiveModeState();
}

class _ScreenLiveModeState extends ConsumerState<ScreenLiveMode> {
  Timer? _t;
  Duration elapsed = const Duration(minutes: 4, seconds: 38);
  bool paused = false;
  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!paused && mounted) {
        setState(() => elapsed = elapsed + const Duration(seconds: 1));
      }
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    const total = Duration(minutes: 12);
    final ratio = elapsed.inSeconds / total.inSeconds;
    return PFrame(
      dark: true,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: PColors.flame,
                    boxShadow: [
                      BoxShadow(
                        color: PColors.flame.withValues(alpha: 0.18),
                        blurRadius: 0,
                        spreadRadius: 6,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'LIVE · ELEMENT 2 OF 4',
                  style: PType.eyebrow(color: PColors.flameSoft),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: PColors.white.withValues(alpha: 0.10),
                    border: Border.all(
                      color: PColors.white.withValues(alpha: 0.28),
                    ),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: InkWell(
                    onTap: () => Navigator.of(context).maybePop(),
                    child: Text(
                      'Exit',
                      style: PType.sans(
                        size: 12,
                        weight: FontWeight.w600,
                        color: PColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 110),
              children: [
                Text(
                  '09:04 · GAME · 12 MINUTES',
                  style: PType.eyebrow(color: PColors.flameSoft),
                ),
                const SizedBox(height: 6),
                Text(
                  'Whispers across the room',
                  style: PType.serif(
                    size: 30,
                    weight: FontWeight.w500,
                    height: 1.1,
                    color: PColors.flame,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Ruth Halim · Medium energy · Paper + pen',
                  style: PType.sans(
                    size: 14,
                    color: PColors.white.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: PColors.white.withValues(alpha: 0.08),
                    border: Border.all(
                      color: PColors.white.withValues(alpha: 0.18),
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'TIME IN ELEMENT',
                        style: PType.eyebrow(
                          color: PColors.white.withValues(alpha: 0.72),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _fmt(elapsed),
                        style: PType.serif(
                          size: 56,
                          weight: FontWeight.w400,
                          color: PColors.flame,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          minHeight: 4,
                          value: ratio.clamp(0.0, 1.0),
                          backgroundColor: PColors.white.withValues(
                            alpha: 0.14,
                          ),
                          valueColor: const AlwaysStoppedAnimation(
                            PColors.flame,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            '${_fmt(elapsed)} / 12:00',
                            style: PType.sans(
                              size: 11,
                              color: PColors.white.withValues(alpha: 0.7),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '+0:42 buffer',
                            style: PType.sans(
                              size: 11,
                              color: PColors.white.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'CUES',
                  style: PType.eyebrow(
                    color: PColors.white.withValues(alpha: 0.72),
                  ),
                ),
                const SizedBox(height: 8),
                RichText(
                  text: TextSpan(
                    style: PType.serif(
                      size: 17,
                      height: 1.55,
                      color: PColors.white,
                    ),
                    children: [
                      const TextSpan(
                        text:
                            "You've handed out slips. They wrote a worry. Now: ",
                      ),
                      TextSpan(
                        text:
                            'pair them off — read each other\'s slip aloud, mountain or molehill?',
                        style: PType.serif(
                          size: 17,
                          height: 1.55,
                          color: PColors.flameSoft,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: PColors.flame.withValues(alpha: 0.12),
                    border: Border.all(
                      color: PColors.flame.withValues(alpha: 0.38),
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'NEXT AT 09:16',
                        style: PType.eyebrow(color: PColors.flameSoft),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Sermon · Held in his hand',
                        style: PType.sans(
                          size: 14,
                          weight: FontWeight.w600,
                          color: PColors.white,
                        ),
                      ),
                      Text(
                        'Pdt. Surya · 18 min',
                        style: PType.sans(
                          size: 12,
                          color: PColors.white.withValues(alpha: 0.82),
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
            color: PColors.liveBg.withValues(alpha: 0.95),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap: () => setState(() => paused = !paused),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      height: 52,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: PColors.white.withValues(alpha: 0.06),
                        border: Border.all(
                          color: PColors.white.withValues(alpha: 0.28),
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        paused ? 'Resume' : 'Pause',
                        style: PType.sans(
                          size: 14,
                          weight: FontWeight.w600,
                          color: PColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: PColors.flame,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Next: Sermon',
                          style: PType.sans(
                            size: 14,
                            weight: FontWeight.w600,
                            color: PColors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        PIcon.chev(color: PColors.white, size: 14),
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

class ScreenPastArchive extends StatelessWidget {
  const ScreenPastArchive({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
      child: Column(
        children: [
          PNav(title: 'Past plans', eyebrow: '12 services'),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: const [
                PChip('2025', active: true),
                SizedBox(width: 6),
                PChip('2024'),
                SizedBox(width: 6),
                PChip('All'),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: const [
                PlanCard(
                  date: 'Sun May 10 · 09:00',
                  theme: 'Two olive trees — service',
                  status: PlanStatus.past,
                  n: '4',
                  dur: '32 min',
                ),
                SizedBox(height: 10),
                PlanCard(
                  date: 'Sun May 3 · 09:00',
                  theme: 'Communion · "one bread, one body"',
                  status: PlanStatus.past,
                  n: '3',
                  dur: '22 min',
                ),
                SizedBox(height: 10),
                PlanCard(
                  date: 'Wed Apr 30 · 19:00',
                  theme: 'Youth night — saying yes',
                  status: PlanStatus.past,
                  n: '3',
                  dur: '24 min',
                  shared: true,
                ),
                SizedBox(height: 10),
                PlanCard(
                  date: 'Sun Apr 26 · 09:00',
                  theme: 'When the well is dry',
                  status: PlanStatus.past,
                  n: '4',
                  dur: '29 min',
                ),
                SizedBox(height: 10),
                PlanCard(
                  date: 'Sun Apr 19 · 09:00',
                  theme: 'Easter — empty tomb, full life',
                  status: PlanStatus.past,
                  n: '5',
                  dur: '38 min',
                  shared: true,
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
