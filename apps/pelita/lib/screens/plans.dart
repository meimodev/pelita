import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../data/fake_api.dart';
import '../ui/primitives.dart';
import 'finalize_claim_dialog.dart';

class ScreenPlansList extends ConsumerWidget {
  const ScreenPlansList({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final session = ref.watch(publishedPlansProvider);
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.tabPlans,
            back: false,
            eyebrow: l.sundayInDays(2),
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
              children: [
                PChip(l.upcomingCount(3), active: true),
                const SizedBox(width: 6),
                PChip(l.sharedCount(2)),
                const SizedBox(width: 6),
                PChip(l.pastCount(12)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: [
                for (var i = 0; i < session.length; i++) ...[
                  PFadeInRise(
                    key: ValueKey('plan-session-${session[i].date}'),
                    delay: PMotion.stagger * i,
                    child: PlanCard(
                      date: session[i].date,
                      theme: session[i].theme,
                      status: session[i].status,
                      n: session[i].n,
                      dur: session[i].dur,
                      shared: false,
                      onTap: () => context.push('/plans/live'),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                PFadeInRise(
                  key: const ValueKey('plan-fixed-may17'),
                  delay: PMotion.stagger * session.length,
                  child: PlanCard(
                    date: 'Sun May 17 · 09:00',
                    theme: 'Held in his hand — perseverance',
                    status: PlanStatus.draft,
                    n: '4',
                    dur: '28 min',
                    shared: true,
                    onTap: () => context.push('/plans/editor'),
                  ),
                ),
                const SizedBox(height: 10),
                PFadeInRise(
                  key: const ValueKey('plan-fixed-may14'),
                  delay: PMotion.stagger * (session.length + 1),
                  child: PlanCard(
                    date: 'Wed May 14 · 19:00',
                    theme: 'Youth night — identity in Christ',
                    status: PlanStatus.ready,
                    n: '3',
                    dur: '22 min',
                    onTap: () => context.push('/plans/editor'),
                  ),
                ),
                const SizedBox(height: 10),
                PFadeInRise(
                  key: const ValueKey('plan-fixed-may24'),
                  delay: PMotion.stagger * (session.length + 2),
                  child: PlanCard(
                    date: 'Sun May 24 · 09:00',
                    theme: 'Communion service',
                    status: PlanStatus.draft,
                    n: '3',
                    dur: '18 min',
                    onTap: () => context.push('/plans/editor'),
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

class ScreenNewPlanSetup extends ConsumerWidget {
  const ScreenNewPlanSetup({super.key});

  Future<void> _draftWithPelita(BuildContext context, WidgetRef ref) async {
    final locale = ref.read(localeProvider);
    final l = AppLocalizations.of(context);
    final draft = await fakeApi.createPlan(
      theme: l.demoSampleTheme,
      audience: 'Adults',
      length: '30 min',
      locale: locale,
    );
    ref.read(currentPlanProvider.notifier).setDraft(draft);
    if (context.mounted) context.push('/plans/new/thinking');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.newPlan,
            eyebrow: l.stepXOfY(1, 2),
            onBack: () => smartBack(context, fallback: '/plans'),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                PSpace.gutter,
                PSpace.xs,
                PSpace.gutter,
                PSpace.tabClear,
              ),
              children: [
                Text(
                  l.newPlanIntro,
                  style: PType.sans(size: 14, color: PColors.ink2, height: 1.5),
                ),
                const SizedBox(height: 22),
                Text(l.when, style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      _SettingRow(
                        icon: PIcon.cal(color: PColors.mute),
                        label: l.date,
                        value: 'Sun, May 17',
                      ),
                      const Divider(height: 1, color: PColors.border),
                      _SettingRow(
                        icon: PIcon.clock(color: PColors.mute),
                        label: l.start,
                        value: '9:00 AM',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text(l.themeOrSermonTopic, style: PType.eyebrow()),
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
                        l.demoSampleTheme,
                        style: PType.sans(size: 16, weight: FontWeight.w500),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l.themesDetected(4),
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
                      child: _DropdownCard(label: l.audience, value: 'Adults'),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _DropdownCard(label: l.length, value: '30 min'),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(l.includeSection, style: PType.eyebrow()),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final (label, on) in [
                      (l.opening, true),
                      (l.song, true),
                      (l.sermon, true),
                      (l.game, true),
                      (l.communion, false),
                      (l.closingPrayer, true),
                    ])
                      PChip(
                        label,
                        active: on,
                        icon: on ? PIcon.check(size: 12) : null,
                      ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(l.language, style: PType.eyebrow()),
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
                    label: l.startBlank,
                    kind: PBtnKind.secondary,
                    block: true,
                    onPressed: () => context.push('/plans/editor'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PBtn(
                    label: l.draftWithPelita,
                    block: true,
                    icon: PIcon.spark(size: 12, color: PColors.night),
                    onPressed: () => _draftWithPelita(context, ref),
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
  bool _reducedMotion = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    ref.read(aiThinkingProvider.notifier).reset();
    _t = Timer.periodic(const Duration(milliseconds: 700), (timer) {
      final n = ref.read(aiThinkingProvider).doneStepCount;
      if (n >= 5) {
        timer.cancel();
        Future.delayed(const Duration(milliseconds: 400), _hydrateAndGo);
      } else {
        ref.read(aiThinkingProvider.notifier).advance();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce == _reducedMotion) return;
    _reducedMotion = reduce;
    if (reduce) {
      _pulse.stop();
      _pulse.value = 0.5;
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  Future<void> _hydrateAndGo() async {
    final locale = ref.read(localeProvider);
    final draft = ref.read(currentPlanProvider).draft;
    if (draft == null) {
      if (mounted) context.go('/plans/new/proposal');
      return;
    }
    final elements = await fakeApi.getStarterProposal(draft, locale);
    ref.read(planElementsProvider.notifier).loadFromProposal(elements);
    if (mounted) context.go('/plans/new/proposal');
  }

  @override
  void dispose() {
    _t?.cancel();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final steps = [
      l.readingYourTheme,
      l.choosingServiceShape,
      l.matchingContent,
      l.balancingTone,
      l.composingRationale,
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
                    l.draftingYourService,
                    style: PType.serif(size: 26, weight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 280,
                    child: Text(
                      l.draftingExplanation,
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
                      l.cancel,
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

class ScreenStarterProposal extends ConsumerWidget {
  const ScreenStarterProposal({super.key});

  String _labelFor(AppLocalizations l, String type) {
    switch (type) {
      case 'song':
        return l.openingSong;
      case 'game':
        return l.groupGame;
      case 'sermon':
        return l.sermon;
      case 'prayer':
        return l.closingPrayer;
      default:
        return type;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final raw = ref.watch(planElementsProvider);
    final draft = ref.watch(currentPlanProvider).draft;
    final themeTitle = draft?.theme ?? l.demoSampleTheme;
    final elements = [
      for (var i = 0; i < raw.length; i++)
        (
          i + 1,
          raw[i].type,
          _labelFor(l, raw[i].type),
          raw[i].title,
          '${raw[i].dur} · ${raw[i].sub}',
          raw[i].ai,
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
                      Text(l.pelitasDraft, style: PType.eyebrow()),
                      const SizedBox(height: 4),
                      Text(
                        themeTitle,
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
                            l.proposalDateLine,
                            style: PType.sans(size: 13, color: PColors.mute),
                          ),
                          const SizedBox(width: 12),
                          PIcon.clock(color: PColors.mute, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            l.proposalDur,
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
                    title: l.whyThesePicks,
                    sub: l.editRegenerateOrSwap,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.proposalRationale,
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
                              label: l.regenerate,
                              icon: PIcon.refresh(size: 12),
                            ),
                            const SizedBox(width: 8),
                            PBtnMini(
                              label: l.tellPelitaWhatToChange,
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
                                        '· ${l.pinned}',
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
                                      label: l.swap,
                                      icon: PIcon.swap(size: 12),
                                      onPressed: () => PSheet.show(
                                        context,
                                        builder: (_) => SwapSheet(
                                          index: e.$1 - 1,
                                          current: raw[e.$1 - 1],
                                        ),
                                        draggableScrollable: true,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    PBtnMini(
                                      label: l.regenerate,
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
                            l.addElement,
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
                const SizedBox(height: PSpace.tabClear),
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
                    label: l.discard,
                    kind: PBtnKind.secondary,
                    block: true,
                    onPressed: () => context.pop(),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PBtn(
                    label: l.keepAndOpen,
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

class SwapSheet extends ConsumerStatefulWidget {
  final int index;
  final PlanElement current;
  const SwapSheet({super.key, required this.index, required this.current});
  @override
  ConsumerState<SwapSheet> createState() => _SwapSheetState();
}

class _SwapSheetState extends ConsumerState<SwapSheet> {
  late Future<List<PlanElement>> _future;
  int _selected = 0;

  @override
  void initState() {
    super.initState();
    final locale = ref.read(localeProvider);
    _future = fakeApi.getSwapAlternatives(widget.current, locale);
  }

  void _commit(List<PlanElement> alts) {
    if (alts.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    final chosen = alts[_selected];
    final next = PlanElement(
      type: chosen.type,
      time: widget.current.time,
      dur: chosen.dur,
      title: chosen.title,
      sub: chosen.sub,
      ai: chosen.ai,
      swapped: true,
      missing: chosen.missing,
    );
    ref.read(planElementsProvider.notifier).replaceAt(widget.index, next);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return FutureBuilder<List<PlanElement>>(
      future: _future,
      builder: (context, snap) {
        final options = snap.data ?? const <PlanElement>[];
        Widget iconFor(String type) {
          switch (type) {
            case 'song':
              return PIcon.note(color: PColors.brick);
            case 'game':
              return PIcon.game(color: PColors.sage);
            case 'sermon':
              return PIcon.doc(color: PColors.night);
            default:
              return PIcon.flame(color: PColors.flameDeep);
          }
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 6, 24, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.swapElementN(widget.index + 1),
                    style: PType.eyebrow(),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l.pickAReplacement,
                    style: PType.serif(size: 22, weight: FontWeight.w500),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l.currently(widget.current.title),
                    style: PType.sans(size: 13, color: PColors.mute),
                  ),
                ],
              ),
            ),
            if (!snap.hasData)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 30),
                child: Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              )
            else if (options.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                child: Text(
                  l.noAlternatives,
                  style: PType.sans(size: 13, color: PColors.mute),
                ),
              )
            else
              for (var i = 0; i < options.length; i++)
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
                  child: InkWell(
                    onTap: () => setState(() => _selected = i),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration:
                          pcardDecoration(
                            borderColor: i == _selected
                                ? PColors.flame
                                : PColors.border,
                          ).copyWith(
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: i == _selected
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
                            child: Center(child: iconFor(options[i].type)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  options[i].title,
                                  style: PType.serif(
                                    size: 16,
                                    weight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '${options[i].dur} · ${options[i].sub}',
                                  style: PType.sans(
                                    size: 12,
                                    color: PColors.mute,
                                  ),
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
                              color: i == _selected
                                  ? PColors.flame
                                  : Colors.transparent,
                              border: i == _selected
                                  ? null
                                  : Border.all(
                                      color: PColors.borderStrong,
                                      width: 1.5,
                                    ),
                            ),
                            child: i == _selected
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
                      label: l.cancel,
                      kind: PBtnKind.secondary,
                      block: true,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: PBtn(
                      label: l.swap,
                      block: true,
                      onPressed: snap.hasData && options.isNotEmpty
                          ? () => _commit(options)
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class ScreenPlanEditor extends ConsumerWidget {
  const ScreenPlanEditor({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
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
                        l.savedAgo('2s'),
                        style: PType.sans(size: 12, color: PColors.mute),
                      ),
                    ],
                  ),
                ),
                PCircleBtn(
                  child: PIcon.share(color: PColors.ink),
                  onTap: () =>
                      PSheet.show(context, builder: (_) => const ShareSheet()),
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
                        ref.watch(currentPlanProvider).draft?.theme ??
                            l.demoSampleTheme,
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
                            l.collaborators(3),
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
                        label: l.reorder,
                        icon: PIcon.drag(size: 14),
                        onPressed: () => context.push('/plans/editor/reorder'),
                      ),
                      const SizedBox(width: 8),
                      PBtnMini(label: l.add, icon: PIcon.plus(size: 12)),
                      const SizedBox(width: 8),
                      PBtnMini(label: l.askPelita, icon: PIcon.spark(size: 12)),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.runSheet, style: PType.eyebrow()),
                      const SizedBox(height: 10),
                      for (var i = 0; i < elements.length; i++)
                        PFadeInRise(
                          key: ValueKey('plan-element-${elements[i].title}'),
                          delay: PMotion.stagger * i,
                          child: _TimelineRow(
                            element: elements[i],
                            last: i == elements.length - 1,
                            onTap: () => context.push('/plans/editor/element'),
                          ),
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
                    label: l.preview,
                    kind: PBtnKind.secondary,
                    block: true,
                    onPressed: () => context.push('/publish/sermon/preview'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PBtn(
                    label: l.finalize,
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
                            Builder(
                              builder: (ctx) => Text(
                                '· ${AppLocalizations.of(ctx).swappedBadge}',
                                style: PType.sans(
                                  size: 10,
                                  weight: FontWeight.w600,
                                  color: PColors.flameDeep,
                                ),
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
    final l = AppLocalizations.of(context);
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
                      l.editElement,
                      style: PType.sans(size: 15, weight: FontWeight.w600),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.pop(),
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
                Text(l.speakerNotes, style: PType.eyebrow()),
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
                              l.autoSavedAgo('2S'),
                              style: PType.eyebrow(),
                            ),
                          ),
                          PBtnMini(label: l.dictate, icon: PIcon.mic(size: 12)),
                          const SizedBox(width: 6),
                          PBtnMini(
                            label: l.tidyWithPelita,
                            icon: PIcon.spark(size: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text(l.linkedSermon, style: PType.eyebrow()),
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
                      PBtnMini(label: l.change, icon: PIcon.swap(size: 12)),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text(l.lengthInService, style: PType.eyebrow()),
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
                              l.target('18 min'),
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
                              l.privateNotes,
                              style: PType.sans(
                                size: 14,
                                weight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              l.privateNotesSub,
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
    final reduce = MediaQuery.disableAnimationsOf(context);
    final dur = reduce ? Duration.zero : const Duration(milliseconds: 150);
    return Semantics(
      toggled: v,
      enabled: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => v = !v),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: AnimatedContainer(
              duration: dur,
              width: 44,
              height: 26,
              decoration: BoxDecoration(
                color: v ? PColors.flame : PColors.borderStrong,
                borderRadius: BorderRadius.circular(999),
              ),
              child: AnimatedAlign(
                duration: dur,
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
    final l = AppLocalizations.of(context);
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
                    l.cancel,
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
                      l.reorder,
                      style: PType.sans(size: 15, weight: FontWeight.w600),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(
                    l.done,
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
              l.dragToReorder,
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
                      text: l.pelitaNote,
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

class ShareSheet extends StatelessWidget {
  const ShareSheet({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 6, 24, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.shareThisPlan,
                style: PType.serif(size: 22, weight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              Text(
                l.sharePlanSub,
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
                      Text('maya@grace.id', style: PType.sans(size: 12)),
                      const SizedBox(width: 4),
                      PIcon.close(size: 12, color: PColors.mute),
                    ],
                  ),
                ),
                Text(
                  l.addByEmail,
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
                for (final (i, t, s, on) in [
                  (0, l.editor, l.editorDesc, true),
                  (1, l.viewer, l.viewerDesc, false),
                ])
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: i == 0
                          ? const Border(
                              bottom: BorderSide(color: PColors.border),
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
                            color: on ? PColors.flame : Colors.transparent,
                            border: Border.all(
                              color: on ? PColors.flame : PColors.borderStrong,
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
                            crossAxisAlignment: CrossAxisAlignment.start,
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
          child: Text(l.alreadyOnPlan, style: PType.eyebrow()),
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
                              bottom: BorderSide(color: PColors.border),
                            )
                          : null,
                    ),
                    child: Row(
                      children: [
                        PAvatar(name: n, size: 28, tone: t),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                label: l.copy,
                kind: PBtnKind.secondary,
                icon: PIcon.link(size: 14),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
          child: PBtn(
            label: l.sendInvite,
            block: true,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ],
    );
  }
}

class ScreenFinalize extends StatelessWidget {
  const ScreenFinalize({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PFrame(
      child: Column(
        children: [
          PNav(title: l.finalizePlan, eyebrow: l.lastCheck),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                PSpace.gutter,
                PSpace.xs,
                PSpace.gutter,
                PSpace.tabClear,
              ),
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
                              l.readyToFinalize,
                              style: PType.sans(
                                size: 14,
                                weight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              l.readyToFinalizeSub(4, '28 min'),
                              style: PType.sans(size: 12, color: PColors.mute),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(l.whatThisWillDo, style: PType.eyebrow()),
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
                  title: l.pelitasLastLook,
                  sub: l.twoSmallThings,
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
                                      text: l.insert30sSilence,
                                      style: PType.sans(
                                        size: 13,
                                        weight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(text: l.beforeClosingPrayer),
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
                              l.remindCollaborators,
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
                    label: l.keepEditing,
                    kind: PBtnKind.secondary,
                    block: true,
                    onPressed: () => context.pop(),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PBtn(
                    label: l.finalize,
                    block: true,
                    onPressed: () => PSheet.show(
                      context,
                      builder: (_) => const FinalizeClaimDialog(),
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

class ScreenLiveMode extends ConsumerStatefulWidget {
  const ScreenLiveMode({super.key});
  @override
  ConsumerState<ScreenLiveMode> createState() => _ScreenLiveModeState();
}

class _ScreenLiveModeState extends ConsumerState<ScreenLiveMode> {
  Timer? _t;
  Duration elapsed = Duration.zero;
  bool paused = false;
  int idx = 0;
  late final PageController _pc;

  @override
  void initState() {
    super.initState();
    _pc = PageController();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!paused && mounted) {
        setState(() => elapsed = elapsed + const Duration(seconds: 1));
      }
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    _pc.dispose();
    super.dispose();
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Duration _parseDur(String dur) {
    final n = int.tryParse(dur.split(' ').first) ?? 0;
    return Duration(minutes: n);
  }

  String _typeLabel(AppLocalizations l, String type) {
    switch (type) {
      case 'song':
        return l.song;
      case 'game':
        return l.game;
      case 'sermon':
        return l.sermon;
      case 'prayer':
        return l.prayer;
      default:
        return type;
    }
  }

  String _cue(AppLocalizations l, String type) {
    switch (type) {
      case 'song':
        return l.liveCueSong;
      case 'game':
        return l.liveCueGame;
      case 'sermon':
        return l.liveCueSermon;
      case 'prayer':
        return l.liveCuePrayer;
      default:
        return '';
    }
  }

  void _go(int next, {bool animate = true}) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    setState(() {
      idx = next;
      elapsed = Duration.zero;
      paused = false;
    });
    if (animate && !reduceMotion) {
      _pc.animateToPage(
        next,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    } else {
      _pc.jumpToPage(next);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final elements = ref.watch(planElementsProvider);

    if (elements.isEmpty) {
      return PFrame(
        dark: true,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l.liveNoPlan,
                  style: PType.serif(
                    size: 26,
                    color: PColors.flame,
                    weight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l.liveNoPlanSub,
                  textAlign: TextAlign.center,
                  style: PType.sans(
                    size: 14,
                    color: PColors.white.withValues(alpha: 0.82),
                  ),
                ),
                const SizedBox(height: 20),
                PBtn(
                  label: l.liveBackToPlans,
                  onPressed: () => context.go('/plans'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final safeIdx = idx.clamp(0, elements.length - 1);
    final current = elements[safeIdx];
    final total = _parseDur(current.dur);
    final ratio = total.inSeconds == 0
        ? 0.0
        : elapsed.inSeconds / total.inSeconds;
    final hasNext = safeIdx < elements.length - 1;
    final next = hasNext ? elements[safeIdx + 1] : null;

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
                  l.live(safeIdx + 1, elements.length),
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
                    onTap: () => context.go('/plans'),
                    child: Text(
                      l.exit,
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
            child: PageView.builder(
              controller: _pc,
              itemCount: elements.length,
              onPageChanged: (i) {
                if (i != idx) {
                  setState(() {
                    idx = i;
                    elapsed = Duration.zero;
                    paused = false;
                  });
                }
              },
              itemBuilder: (_, i) {
                final e = elements[i];
                final type = _typeLabel(l, e.type).toUpperCase();
                return ListView(
                  padding: const EdgeInsets.fromLTRB(24, 14, 24, 110),
                  children: [
                    Text(
                      '${e.time} · $type · ${e.dur}',
                      style: PType.eyebrow(color: PColors.flameSoft),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      e.title,
                      style: PType.serif(
                        size: 30,
                        weight: FontWeight.w500,
                        height: 1.1,
                        color: PColors.flame,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      e.sub,
                      style: PType.sans(
                        size: 14,
                        color: PColors.cream.withValues(alpha: 0.92),
                      ),
                    ),
                    const SizedBox(height: 22),
                    if (i == safeIdx)
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: PColors.white.withValues(alpha: 0.08),
                          border: Border.all(
                            color: PColors.white.withValues(alpha: 0.22),
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          children: [
                            Text(
                              l.timeInElement,
                              style: PType.eyebrow(
                                color: PColors.cream.withValues(alpha: 0.80),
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
                                  alpha: 0.16,
                                ),
                                valueColor: const AlwaysStoppedAnimation(
                                  PColors.flame,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${_fmt(elapsed)} / ${_fmt(total)}',
                              style: PType.sans(
                                size: 11,
                                color: PColors.cream.withValues(alpha: 0.78),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 20),
                    Text(
                      l.cues,
                      style: PType.eyebrow(
                        color: PColors.cream.withValues(alpha: 0.80),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _cue(l, e.type),
                      style: PType.serif(
                        size: 17,
                        height: 1.55,
                        color: PColors.cream,
                      ),
                    ),
                    if (next != null && i == safeIdx) ...[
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
                              l.liveNextAt(next.time),
                              style: PType.eyebrow(color: PColors.flameSoft),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${_typeLabel(l, next.type)} · ${next.title}',
                              style: PType.sans(
                                size: 14,
                                weight: FontWeight.w600,
                                color: PColors.cream,
                              ),
                            ),
                            Text(
                              l.liveTypeDur(next.sub, next.dur),
                              style: PType.sans(
                                size: 12,
                                color: PColors.cream.withValues(alpha: 0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
            color: PColors.liveBg.withValues(alpha: 0.95),
            child: Row(
              children: [
                if (safeIdx > 0) ...[
                  _LiveSecondaryBtn(
                    icon: PIcon.chev(color: PColors.white, size: 14),
                    onTap: () => _go(safeIdx - 1),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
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
                        paused ? l.liveResume : l.livePause,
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
                  child: InkWell(
                    onTap: hasNext
                        ? () => _go(safeIdx + 1)
                        : () => context.go('/plans'),
                    borderRadius: BorderRadius.circular(14),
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
                            hasNext
                                ? l.liveNext(_typeLabel(l, next!.type))
                                : l.liveEndOfPlan,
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveSecondaryBtn extends StatelessWidget {
  final Widget icon;
  final VoidCallback onTap;
  const _LiveSecondaryBtn({required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 52,
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: PColors.white.withValues(alpha: 0.06),
          border: Border.all(color: PColors.white.withValues(alpha: 0.28)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Transform.rotate(angle: 3.14159, child: icon),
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
