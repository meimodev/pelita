import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../ui/primitives.dart';

class ScreenContributeHome extends StatelessWidget {
  const ScreenContributeHome({super.key});
  @override
  Widget build(BuildContext context) {
    final ops = [
      (
        '🖥',
        'Server infrastructure',
        'Recurring monthly · resets 1st',
        '\$640',
        '\$612',
        0.96,
        PColors.flame,
      ),
      (
        '✨',
        'AI assistance fund',
        'Recurring monthly · pays for sermon drafts, etc.',
        '\$420',
        '\$310',
        0.74,
        PColors.flame,
      ),
      (
        '🌱',
        'Indonesian content seed',
        'One-time · pay 5 trusted authors to seed library',
        '\$3,000',
        '\$1,840',
        0.61,
        PColors.sage,
      ),
      (
        '📋',
        'Tax / nonprofit registration',
        'One-time · enables tax-deductible giving',
        '\$1,200',
        '\$240',
        0.20,
        PColors.night,
      ),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: 'Contribute',
            eyebrow: 'Free without compromise',
            onBack: () => smartBack(context, fallback: '/account'),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 110),
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: PColors.night,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: -40,
                        right: -40,
                        child: Opacity(
                          opacity: 0.16,
                          child: const PelitaMark(size: 180),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'MAY COSTS · SO FAR',
                            style: PType.eyebrow(color: PColors.flameSoft),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '\$1,420 / \$1,600',
                            style: PType.serif(
                              size: 30,
                              weight: FontWeight.w500,
                              color: PColors.cream,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(3),
                            child: LinearProgressIndicator(
                              value: 0.88,
                              minHeight: 6,
                              backgroundColor: PColors.white.withValues(
                                alpha: 0.12,
                              ),
                              valueColor: const AlwaysStoppedAnimation(
                                PColors.flame,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "86 people are covering this month. We're \$180 short — that's about 30 hours of server time and 4,000 AI drafts.",
                            style: PType.sans(
                              size: 13,
                              color: PColors.cream.withValues(alpha: 0.78),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text('ACTIVE OPERATIONS', style: PType.eyebrow()),
                const SizedBox(height: 10),
                for (final o in ops)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () => context.push('/contribute/flow'),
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 38,
                                  height: 38,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: PColors.creamWarm,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    o.$1,
                                    style: const TextStyle(fontSize: 18),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        o.$2,
                                        style: PType.sans(
                                          size: 15,
                                          weight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        o.$3,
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
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      style: PType.sans(
                                        size: 12,
                                        color: PColors.ink2,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: o.$5,
                                          style: PType.sans(
                                            size: 12,
                                            weight: FontWeight.w600,
                                            color: PColors.ink2,
                                          ),
                                        ),
                                        const TextSpan(text: ' raised '),
                                        TextSpan(
                                          text: 'of ${o.$4}',
                                          style: PType.sans(
                                            size: 12,
                                            color: PColors.mute,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Text(
                                  '${(o.$6 * 100).round()}%',
                                  style: PType.mono(
                                    size: 10,
                                    color: PColors.mute,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: LinearProgressIndicator(
                                value: o.$6,
                                minHeight: 4,
                                backgroundColor: PColors.creamWarm,
                                valueColor: AlwaysStoppedAnimation(o.$7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 14),
                InkWell(
                  onTap: () => context.push('/contribute/report'),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: PColors.creamWarm,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: PColors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(child: PIcon.doc(color: PColors.ink)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Where every dollar went',
                                style: PType.sans(
                                  size: 14,
                                  weight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '2024 transparency report · signed',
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
              label: 'Give where most needed',
              block: true,
              onPressed: () => context.push('/contribute/flow'),
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenContributeFlow extends StatefulWidget {
  const ScreenContributeFlow({super.key});
  @override
  State<ScreenContributeFlow> createState() => _ScreenContributeFlowState();
}

class _ScreenContributeFlowState extends State<ScreenContributeFlow> {
  int amt = 2;
  int freq = 1;
  @override
  Widget build(BuildContext context) {
    final amounts = ['\$5', '\$10', '\$25', '\$50'];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: 'Server infrastructure',
            eyebrow: 'Operation · recurring monthly',
            onBack: () => smartBack(context, fallback: '/contribute'),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 110),
              children: [
                Text('AMOUNT', style: PType.eyebrow()),
                const SizedBox(height: 8),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 4,
                  childAspectRatio: 2.3,
                  crossAxisSpacing: 6,
                  mainAxisSpacing: 6,
                  children: [
                    for (var i = 0; i < amounts.length; i++)
                      InkWell(
                        onTap: () => setState(() => amt = i),
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          decoration: BoxDecoration(
                            color: i == amt ? PColors.night : PColors.white,
                            border: Border.all(
                              color: i == amt ? PColors.night : PColors.border,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            amounts[i],
                            style: PType.sans(
                              size: 15,
                              weight: FontWeight.w600,
                              color: i == amt ? PColors.cream : PColors.ink2,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Custom amount',
                    hintStyle: PType.sans(size: 16, color: PColors.mute),
                    filled: true,
                    fillColor: PColors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: PColors.border,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text('FREQUENCY', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      for (var i = 0; i < 2; i++)
                        InkWell(
                          onTap: () => setState(() => freq = i),
                          child: Container(
                            padding: const EdgeInsets.all(14),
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
                                    color: i == freq
                                        ? PColors.flame
                                        : Colors.transparent,
                                    border: Border.all(
                                      color: i == freq
                                          ? PColors.flame
                                          : PColors.borderStrong,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: i == freq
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
                                        i == 0 ? 'One time' : 'Monthly',
                                        style: PType.sans(
                                          size: 14,
                                          weight: FontWeight.w600,
                                        ),
                                      ),
                                      if (i == 1)
                                        Text(
                                          'Resets every 1st',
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
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text('SUMMARY', style: PType.eyebrow()),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      for (final (i, l, v) in const [
                        (0, 'You give', '\$25.00 / month'),
                        (1, 'Processor fee', '−\$1.07'),
                        (2, 'Reaches Pelita', '\$23.93'),
                      ])
                        Container(
                          decoration: BoxDecoration(
                            border: i < 2
                                ? const Border(
                                    bottom: BorderSide(color: PColors.border),
                                  )
                                : null,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l,
                                  style: PType.sans(
                                    size: 13,
                                    weight: i == 2
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                    color: i == 2 ? PColors.ink : PColors.mute,
                                  ),
                                ),
                              ),
                              Text(
                                v,
                                style: PType.sans(
                                  size: 13,
                                  weight: i == 2
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: i == 2
                                      ? PColors.flameDeep
                                      : PColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'PELITA IS NOT A REGISTERED NONPROFIT (YET). YOUR GIFT IS NOT TAX-DEDUCTIBLE.',
                  style: PType.eyebrow(),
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
              label: 'Continue to payment',
              block: true,
              onPressed: () => context.go('/contribute/success'),
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenContributeSuccess extends StatelessWidget {
  const ScreenContributeSuccess({super.key});
  @override
  Widget build(BuildContext context) {
    return PFrame(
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
                  color: PColors.flameWash,
                ),
                child: Center(
                  child: PIcon.check(color: PColors.flameDeep, size: 44),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Thank you.',
                style: PType.serif(
                  size: 28,
                  weight: FontWeight.w500,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: 280,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: PType.sans(
                      size: 15,
                      color: PColors.ink2,
                      height: 1.5,
                    ),
                    children: [
                      const TextSpan(text: 'Your '),
                      TextSpan(
                        text: '\$25',
                        style: PType.sans(size: 15, weight: FontWeight.w600),
                      ),
                      const TextSpan(text: ' covers about '),
                      TextSpan(
                        text: '4 days of server costs',
                        style: PType.sans(
                          size: 15,
                          weight: FontWeight.w600,
                          color: PColors.flameDeep,
                        ),
                      ),
                      const TextSpan(text: ' and '),
                      TextSpan(
                        text: '700 AI sermon drafts',
                        style: PType.sans(
                          size: 15,
                          weight: FontWeight.w600,
                          color: PColors.flameDeep,
                        ),
                      ),
                      const TextSpan(text: '.'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Receipt emailed to eli@grace.id',
                style: PType.sans(size: 13, color: PColors.mute),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: 280,
                child: PBtn(
                  label: 'Back to home',
                  block: true,
                  onPressed: () => context.go('/home'),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: 280,
                child: Text(
                  "We'll send a transparency receipt at the end of every quarter — exactly where this went.",
                  textAlign: TextAlign.center,
                  style: PType.sans(size: 12, color: PColors.mute, height: 1.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ScreenTransparencyReport extends StatelessWidget {
  const ScreenTransparencyReport({super.key});
  @override
  Widget build(BuildContext context) {
    final breakdown = [
      ('Server infrastructure', '\$7,420', '42%', PColors.flame, 42),
      ('AI services', '\$3,930', '22%', PColors.flameDeep, 22),
      ('Indonesian content seed', '\$3,210', '18%', PColors.sage, 18),
      ('Payment processor fees', '\$1,790', '10%', PColors.night, 10),
      ('Tooling + misc', '\$1,500', '8%', PColors.brick, 8),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: '2024 in review',
            eyebrow: 'Transparency report',
            onBack: () => smartBack(context, fallback: '/contribute'),
            trailing: [PCircleBtn(child: PIcon.share(color: PColors.ink))],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 80),
              children: [
                const Center(child: POrnament('Year 1 · 12 months')),
                const SizedBox(height: 18),
                RichText(
                  text: TextSpan(
                    style: PType.serif(
                      size: 17,
                      height: 1.6,
                      weight: FontWeight.w400,
                    ),
                    children: [
                      const TextSpan(
                        text:
                            'We launched in March 2024. By December, 4,180 leaders had planned ',
                      ),
                      TextSpan(
                        text: '2,830 services',
                        style: PType.serif(
                          size: 17,
                          weight: FontWeight.w600,
                          color: PColors.flameDeep,
                        ),
                      ),
                      const TextSpan(
                        text: ' with Pelita. None of it was paywalled.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Here's where every dollar went.",
                  style: PType.serif(size: 17, height: 1.6),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    for (final (n, l) in const [
                      ('\$18,420', 'received'),
                      ('\$17,850', 'spent'),
                      ('\$570', 'reserve'),
                    ]) ...[
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: pcardDecoration().copyWith(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                n,
                                style: PType.serif(
                                  size: 18,
                                  weight: FontWeight.w500,
                                ),
                              ),
                              Text(l.toUpperCase(), style: PType.eyebrow()),
                            ],
                          ),
                        ),
                      ),
                      if (l != 'reserve') const SizedBox(width: 8),
                    ],
                  ],
                ),
                const SizedBox(height: 20),
                Text('HOW \$17,850 WAS SPENT', style: PType.eyebrow()),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: SizedBox(
                    height: 14,
                    child: Row(
                      children: [
                        for (final b in breakdown)
                          Expanded(
                            flex: b.$5,
                            child: Container(color: b.$4),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                for (final b in breakdown)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: b.$4,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(b.$1, style: PType.sans(size: 13)),
                        ),
                        Text(
                          b.$3,
                          style: PType.mono(size: 11, color: PColors.mute),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          b.$2,
                          style: PType.mono(
                            size: 13,
                            weight: FontWeight.w600,
                            color: PColors.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: PColors.creamWarm,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    '"A small thing was tested in 2024: that something useful could be made and stay free. It worked. Thank you for the gifts — every receipt is preserved in our records. Coming in 2025: nonprofit registration so your gifts can be tax-deductible."',
                    style: PType.serif(
                      size: 14,
                      height: 1.6,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '— Eli Tanudjaja, operator',
                  style: PType.sans(size: 12, color: PColors.mute),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenMyContributions extends StatelessWidget {
  const ScreenMyContributions({super.key});
  @override
  Widget build(BuildContext context) {
    final past = [
      ('May 1, 2025', 'Server infrastructure', '\$25'),
      ('Apr 1, 2025', 'Server infrastructure', '\$25'),
      ('Mar 18, 2025', 'AI assistance fund', '\$50'),
      ('Mar 1, 2025', 'Server infrastructure', '\$25'),
      ('Feb 14, 2025', 'Indonesian content seed', '\$100'),
      ('Feb 1, 2025', 'Server infrastructure', '\$25'),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: 'My contributions',
            eyebrow: '\$320 total · 12 months',
            onBack: () => smartBack(context, fallback: '/contribute'),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 60),
              children: [
                Text('RECURRING · 1 ACTIVE', style: PType.eyebrow()),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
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
                              'Server infrastructure',
                              style: PType.serif(
                                size: 17,
                                weight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Text(
                            '\$25 /mo',
                            style: PType.mono(
                              size: 13,
                              weight: FontWeight.w600,
                              color: PColors.ink,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Next charge June 1 · 18 days · paid 8 times',
                        style: PType.sans(size: 12, color: PColors.mute),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const PBtnMini(label: 'Modify'),
                          const SizedBox(width: 6),
                          const PBtnMini(label: 'Pause'),
                          const SizedBox(width: 6),
                          PBtnMini(label: 'Cancel', color: PColors.brick),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text('PAST · 13', style: PType.eyebrow()),
                const SizedBox(height: 10),
                Container(
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      for (var i = 0; i < past.length; i++)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            border: i < past.length - 1
                                ? const Border(
                                    bottom: BorderSide(color: PColors.border),
                                  )
                                : null,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      past[i].$2,
                                      style: PType.sans(
                                        size: 13,
                                        weight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      past[i].$1.toUpperCase(),
                                      style: PType.mono(
                                        size: 10,
                                        color: PColors.mute,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                past[i].$3,
                                style: PType.mono(
                                  size: 13,
                                  weight: FontWeight.w600,
                                  color: PColors.ink,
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
