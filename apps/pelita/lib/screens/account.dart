import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../data/demo_reset.dart';
import '../ui/primitives.dart';
import 'edge.dart';

class _RowItem {
  final String label;
  final String value;
  final PIcon Function({double size, Color? color}) icon;
  final Color color;
  final bool danger;
  final String? route;
  final VoidCallback? onAction;
  const _RowItem(
    this.label,
    this.value,
    this.icon,
    this.color, {
    this.danger = false,
    this.route,
    this.onAction,
  });
}

class ScreenAccountHome extends ConsumerWidget {
  const ScreenAccountHome({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final lib = [
      _RowItem(
        l.rowFavorites,
        '38',
        PIcon.heart,
        PColors.brick,
        route: '/account/favorites',
      ),
      _RowItem(
        l.rowFollowing,
        '12',
        PIcon.users,
        PColors.sage,
        route: '/account/following',
      ),
      _RowItem(
        l.rowTeams,
        '2',
        PIcon.users,
        PColors.night,
        route: '/account/teams',
      ),
      _RowItem(
        l.rowNotifications,
        l.valueNotificationsNew(3),
        PIcon.bell,
        PColors.flameDeep,
        route: '/account/notifications',
      ),
    ];
    final pel = [
      _RowItem(
        l.rowContribute,
        l.valueContributeMonthly,
        PIcon.flame,
        PColors.flameDeep,
        route: '/contribute',
      ),
      _RowItem(
        l.rowTransparency,
        l.valueYearInReview,
        PIcon.doc,
        PColors.ink2,
        route: '/contribute/report',
      ),
      _RowItem(
        l.rowAIUsage,
        l.valueAIUsageThisMonth,
        PIcon.spark,
        PColors.flameDeep,
        onAction: () =>
            PSheet.showCenter(context, builder: (_) => const AIQuotaModal()),
      ),
    ];
    final settings = [
      _RowItem(
        l.rowLanguage,
        l.valueLanguageEnglish,
        PIcon.globe,
        PColors.mute,
        route: '/account/language',
      ),
      _RowItem(
        l.rowNotifications,
        l.valueNotificationsOnCount,
        PIcon.bell,
        PColors.mute,
        route: '/account/notifications',
      ),
      _RowItem(
        l.rowPrivacyData,
        '',
        PIcon.flag,
        PColors.mute,
        route: '/account/settings',
      ),
      _RowItem(l.rowSignOut, '', PIcon.close, PColors.brick, danger: true),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.accountTitle,
            back: false,
            eyebrow: l.accountMemberSince,
            trailing: [
              PCircleBtn(
                child: PIcon.settings(color: PColors.ink),
                onTap: () => context.push('/account/settings'),
              ),
            ],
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
                ThreeFingerLongPress(
                  onTrigger: () {
                    resetDemoState(ref);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Demo state reset'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    context.go('/welcome');
                  },
                  child: InkWell(
                    onTap: () => context.push('/account/edit'),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: pcardDecoration().copyWith(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const PAvatar(name: 'Eli Tanudjaja', size: 56),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Eli Tanudjaja',
                                  style: PType.serif(
                                    size: 19,
                                    weight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  l.accountChurchRole,
                                  style: PType.sans(
                                    size: 12,
                                    color: PColors.mute,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    for (final (n, lbl) in [
                                      ('11', l.accountStatPublished),
                                      ('184', l.accountStatFollowers),
                                      ('620', l.accountStatUps),
                                    ])
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 14,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            PCountUp(
                                              to: int.tryParse(n) ?? 0,
                                              style: PType.sans(
                                                size: 13,
                                                weight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              lbl.toUpperCase(),
                                              style: PType.eyebrow(),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          PIcon.chev(color: PColors.mute),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                PFadeInRise(
                  delay: PMotion.stagger,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.accountSectionLibrary, style: PType.eyebrow()),
                      const SizedBox(height: 8),
                      _Group(items: lib),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                PFadeInRise(
                  delay: PMotion.stagger * 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.accountSectionPelita, style: PType.eyebrow()),
                      const SizedBox(height: 8),
                      _Group(items: pel),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                PFadeInRise(
                  delay: PMotion.stagger * 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.accountSectionSettings, style: PType.eyebrow()),
                      const SizedBox(height: 8),
                      _Group(items: settings),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Center(child: Text(l.accountFooter, style: PType.eyebrow())),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Group extends StatelessWidget {
  final List<_RowItem> items;
  const _Group({required this.items});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: pcardDecoration().copyWith(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++)
            InkWell(
              onTap:
                  items[i].onAction ??
                  (items[i].route == null
                      ? null
                      : () => context.push(items[i].route!)),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  border: i < items.length - 1
                      ? const Border(bottom: BorderSide(color: PColors.border))
                      : null,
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
                      child: Center(
                        child: items[i].icon(color: items[i].color, size: 16),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        items[i].label,
                        style: PType.sans(
                          size: 14,
                          weight: FontWeight.w600,
                          color: items[i].danger ? PColors.brick : PColors.ink,
                        ),
                      ),
                    ),
                    if (items[i].value.isNotEmpty)
                      Text(
                        items[i].value,
                        style: PType.sans(size: 12, color: PColors.mute),
                      ),
                    if (!items[i].danger) ...[
                      const SizedBox(width: 6),
                      PIcon.chev(color: PColors.mute),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ScreenEditProfile extends StatelessWidget {
  const ScreenEditProfile({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final rows = [
      (l.fieldDisplayName, 'Eli Tanudjaja', false),
      (
        l.fieldBio,
        'Worship leader. Loves how Tuesday morning is the real test of Sunday.',
        true,
      ),
      (l.fieldChurch, 'Gereja Anugerah · Bandung', false),
      (l.fieldRole, 'Worship leader', false),
      (l.fieldLanguagesWriteIn, 'English, Indonesian', false),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.editProfileTitle,
            onBack: () => smartBack(context, fallback: '/account'),
            trailing: [
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  l.save,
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
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 80),
              children: [
                Center(
                  child: Stack(
                    children: [
                      const PAvatar(name: 'Eli Tanudjaja', size: 84),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: PColors.flame,
                            border: Border.all(color: PColors.cream, width: 3),
                          ),
                          child: Center(
                            child: PIcon.plus(size: 16, color: PColors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    l.changePhoto,
                    style: PType.sans(
                      size: 13,
                      weight: FontWeight.w600,
                      color: PColors.flameDeep,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                for (final r in rows) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.$1.toUpperCase(), style: PType.eyebrow()),
                        const SizedBox(height: 6),
                        TextField(
                          controller: TextEditingController(text: r.$2),
                          maxLines: r.$3 ? 4 : 1,
                          style: PType.sans(size: 16),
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
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: PColors.border,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: PColors.flame,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            contentPadding: const EdgeInsets.all(12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenSettings extends StatelessWidget {
  const ScreenSettings({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final sections = [
      (
        l.settingsSectionGeneral,
        [
          (l.settingsLanguage, l.valueLanguageEnglish, PIcon.globe, false),
          (l.settingsTheme, l.valueMatchSystem, PIcon.flame, false),
          (l.settingsDefaultPlanLength, l.valueMinutes(30), PIcon.clock, false),
        ],
      ),
      (
        l.settingsSectionAI,
        [
          (l.settingsAIUsageMonth, l.valueAIUsageRatio, PIcon.spark, false),
          (l.settingsShowAILabels, l.valueOn, PIcon.flag, false),
          (l.settingsAutoScreen, l.valueOn, PIcon.check, false),
        ],
      ),
      (
        l.settingsSectionNotifications,
        [
          (l.settingsServiceReminders, l.valueOn, PIcon.bell, false),
          (l.settingsCommentsShared, l.valueOn, PIcon.bell, false),
          (l.settingsNewFromFollow, l.valueOff, PIcon.bell, false),
          (l.settingsPelitaNews, l.valueOff, PIcon.bell, false),
        ],
      ),
      (
        l.settingsSectionPrivacyData,
        [
          (l.settingsShowInSearch, l.valueYes, PIcon.globe, false),
          (l.settingsExportData, '', PIcon.share, false),
          (l.settingsDeleteAccount, '', PIcon.trash, true),
        ],
      ),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.settingsTitle,
            onBack: () => smartBack(context, fallback: '/account'),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 60),
              children: [
                for (final s in sections) ...[
                  Text(s.$1.toUpperCase(), style: PType.eyebrow()),
                  const SizedBox(height: 8),
                  Container(
                    decoration: pcardDecoration().copyWith(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        for (var ri = 0; ri < s.$2.length; ri++)
                          InkWell(
                            onTap:
                                s.$2[ri].$4 &&
                                    s.$2[ri].$1 == l.settingsDeleteAccount
                                ? () => context.push('/edge/delete')
                                : null,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 14,
                              ),
                              decoration: BoxDecoration(
                                border: ri < s.$2.length - 1
                                    ? const Border(
                                        bottom: BorderSide(
                                          color: PColors.border,
                                        ),
                                      )
                                    : null,
                              ),
                              child: Row(
                                children: [
                                  s.$2[ri].$3(
                                    color: s.$2[ri].$4
                                        ? PColors.brick
                                        : PColors.mute,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      s.$2[ri].$1,
                                      style: PType.sans(
                                        size: 14,
                                        weight: FontWeight.w600,
                                        color: s.$2[ri].$4
                                            ? PColors.brick
                                            : PColors.ink,
                                      ),
                                    ),
                                  ),
                                  if (s.$2[ri].$2.isNotEmpty)
                                    Text(
                                      s.$2[ri].$2,
                                      style: PType.sans(
                                        size: 12,
                                        color: PColors.mute,
                                      ),
                                    ),
                                  if (!s.$2[ri].$4) ...[
                                    const SizedBox(width: 6),
                                    PIcon.chev(color: PColors.mute),
                                  ],
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenNotifications extends StatelessWidget {
  const ScreenNotifications({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final groups = [
      (
        l.sectionToday,
        [
          (
            PIcon.users,
            PColors.sage,
            'Ruth Halim joined your team',
            'Sun May 17 · perseverance',
            true,
            '32m',
          ),
          (
            PIcon.bell,
            PColors.flameDeep,
            'Reminder: Sunday service in 24h',
            'Held in his hand — perseverance',
            false,
            '2h',
          ),
          (
            PIcon.thumb,
            PColors.night,
            '"Held in his hand" crossed 400 upvotes',
            'Author milestone',
            false,
            '6h',
          ),
        ],
      ),
      (
        l.sectionYesterday,
        [
          (
            PIcon.warn,
            PColors.flameDeep,
            'Your draft "When obedience is quiet" has been auto-saved',
            "You've been away for 12 hours",
            false,
            '1d',
          ),
          (
            PIcon.doc,
            PColors.night,
            'Pdt. Surya published a new sermon',
            'On second chances · 20 min',
            false,
            '1d',
          ),
        ],
      ),
      (
        l.sectionEarlier,
        [
          (
            PIcon.flame,
            PColors.flameDeep,
            'Thanks for your \$25 contribution',
            'May server costs · receipt emailed',
            false,
            '3d',
          ),
          (
            PIcon.flag,
            PColors.brick,
            'A report on your content was dismissed',
            'No action needed',
            false,
            '5d',
          ),
        ],
      ),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.notificationsTitle,
            onBack: () => smartBack(context, fallback: '/account'),
            trailing: [
              TextButton(
                onPressed: () {},
                child: Text(
                  l.notificationsMarkAllRead,
                  style: PType.sans(
                    size: 13,
                    weight: FontWeight.w600,
                    color: PColors.flameDeep,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 60),
              children: [
                for (final g in groups) ...[
                  Text(g.$1.toUpperCase(), style: PType.eyebrow()),
                  const SizedBox(height: 8),
                  for (final it in g.$2)
                    Padding(
                      padding: const EdgeInsets.only(bottom: PSpace.sm),
                      child: PListRow(
                        padding: const EdgeInsets.all(PSpace.md),
                        leading: PIconTile(
                          size: 34,
                          child: it.$1(color: it.$2, size: 16),
                        ),
                        title: it.$3,
                        sub: it.$4,
                        serifTitle: false,
                        trailing: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              it.$6,
                              style: PType.mono(size: 10, color: PColors.mute),
                            ),
                            if (it.$5) ...[
                              const SizedBox(height: PSpace.xs),
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: PColors.flame,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 12),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScreenFavorites extends StatelessWidget {
  const ScreenFavorites({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.favoritesTitle,
            eyebrow: l.favoritesSavedCount(38),
            onBack: () => smartBack(context, fallback: '/account'),
          ),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: [
                PChip(l.chipAll, active: true),
                const SizedBox(width: 6),
                PChip(l.chipSermonsCount(21)),
                const SizedBox(width: 6),
                PChip(l.chipGamesCount(8)),
                const SizedBox(width: 6),
                PChip(l.chipSongsCount(9)),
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
                  title: 'When obedience is quiet',
                  author: 'Maya Chen',
                  theme: 'obedience',
                  len: '15 min',
                  ups: 142,
                ),
                SizedBox(height: 10),
                ContentCard(
                  wide: true,
                  type: ContentType.game,
                  title: 'Two stones, one promise',
                  author: 'Bryan Ng',
                  theme: 'trust',
                  len: '10 min',
                  ups: 86,
                ),
                SizedBox(height: 10),
                ContentCard(
                  wide: true,
                  type: ContentType.song,
                  title: 'Dalam terang-Mu',
                  author: 'Levi Saputra',
                  theme: 'worship',
                  len: '3:48',
                  ups: 356,
                ),
                SizedBox(height: 10),
                ContentCard(
                  wide: true,
                  type: ContentType.sermon,
                  title: 'The long obedience',
                  author: 'Maya Chen',
                  theme: 'perseverance',
                  len: '22 min',
                  ups: 211,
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

class ScreenFollowing extends StatelessWidget {
  const ScreenFollowing({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final people = [
      (
        'Pdt. Surya Pranata',
        'Gereja Anugerah · Bandung',
        '14 sermons · 2.3k ↑',
      ),
      ('Maya Chen', 'Tabernacle of Hope · Singapore', '9 sermons · 1.1k ↑'),
      ('Bryan Ng', 'Reformed Indo Fellowship', '3 sermons · 6 games · 220 ↑'),
      ('Ruth Halim', 'Gereja Anugerah · Jakarta', '6 games · 88 ↑'),
      ('Ayu Wijaya', 'Worship collective', '11 songs · 700 ↑'),
      ('Levi Saputra', 'Independent', '8 songs · 540 ↑'),
    ];
    const tones = [
      PAvatarTone.flame,
      PAvatarTone.night,
      PAvatarTone.sage,
      PAvatarTone.cream,
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.followingTitle,
            onBack: () => smartBack(context, fallback: '/account'),
          ),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: [
                PChip(l.followingChipFollowing(12), active: true),
                const SizedBox(width: 6),
                PChip(l.followingChipFollowers(184)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: [
                for (var i = 0; i < people.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: pcardDecoration().copyWith(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          PAvatar(
                            name: people[i].$1,
                            size: 42,
                            tone: tones[i % tones.length],
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  people[i].$1,
                                  style: PType.sans(
                                    size: 14,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  people[i].$2,
                                  style: PType.sans(
                                    size: 12,
                                    color: PColors.mute,
                                  ),
                                ),
                                Text(
                                  people[i].$3.toUpperCase(),
                                  style: PType.eyebrow(),
                                ),
                              ],
                            ),
                          ),
                          PBtn(
                            label: l.btnFollowing,
                            kind: PBtnKind.secondary,
                            small: true,
                          ),
                        ],
                      ),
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

class ScreenTeams extends StatelessWidget {
  const ScreenTeams({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final teams = [
      (
        'Gereja Anugerah · Worship',
        '6 members · 12 shared plans',
        ['EM', 'BN', 'RH', 'MK', 'SY', 'AW'],
      ),
      (
        'Sunday morning leads',
        '3 members · 4 shared plans',
        ['EM', 'PS', 'MC'],
      ),
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.teamsTitle,
            eyebrow: l.teamsEyebrowCount(2),
            onBack: () => smartBack(context, fallback: '/account'),
            trailing: [
              PCircleBtn(
                bg: PColors.flame,
                child: PIcon.plus(color: PColors.white),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: [
                for (final t in teams)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: pcardDecoration().copyWith(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      t.$1,
                                      style: PType.serif(
                                        size: 17,
                                        weight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      t.$2,
                                      style: PType.sans(
                                        size: 12,
                                        color: PColors.mute,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              PBtnMini(label: l.btnSettings),
                            ],
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            height: 28,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                for (var j = 0; j < t.$3.length; j++)
                                  Positioned(
                                    left: j * 18.0,
                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: PColors.creamWarm,
                                        border: Border.all(
                                          color: PColors.white,
                                          width: 2,
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        t.$3[j],
                                        style: PType.sans(
                                          size: 11,
                                          weight: FontWeight.w600,
                                          color: PColors.night,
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
                Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(
                    color: PColors.creamWarm,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: PColors.borderStrong),
                  ),
                  child: Column(
                    children: [
                      Center(
                        child: Text(
                          l.teamsJoinTitle,
                          style: PType.serif(size: 16, weight: FontWeight.w500),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Center(
                        child: Text(
                          l.teamsJoinSub,
                          style: PType.sans(size: 12, color: PColors.mute),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          PBtn(
                            label: l.btnPasteLink,
                            small: true,
                            kind: PBtnKind.secondary,
                          ),
                          const SizedBox(width: 8),
                          PBtn(
                            label: l.btnScanQR,
                            small: true,
                            kind: PBtnKind.secondary,
                          ),
                        ],
                      ),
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

class ScreenLanguage extends ConsumerWidget {
  const ScreenLanguage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final currentLocale = ref.watch(localeProvider);
    final isEn = currentLocale.languageCode == 'en';
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.languageTitle,
            onBack: () => smartBack(context, fallback: '/account'),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 60),
              children: [
                Text(
                  l.languageIntro,
                  style: PType.sans(size: 13, color: PColors.mute, height: 1.5),
                ),
                const SizedBox(height: 20),
                Text(l.languageSectionApp, style: PType.eyebrow()),
                const SizedBox(height: 8),
                _LangGroup(
                  items: [
                    (l.languageOptionEnglish, isEn, const Locale('en')),
                    (l.languageOptionIndonesian, !isEn, const Locale('id')),
                  ],
                  onTap: (locale) =>
                      ref.read(localeProvider.notifier).state = locale,
                ),
                const SizedBox(height: 20),
                Text(l.languageSectionContent, style: PType.eyebrow()),
                const SizedBox(height: 8),
                _LangGroup(
                  items: [
                    (l.languageOptionEnglish, true, null),
                    (l.languageOptionIndonesian, true, null),
                    (l.languageOptionBilingual, true, null),
                  ],
                  checkbox: true,
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: PColors.creamWarm,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: RichText(
                    text: TextSpan(
                      style: PType.sans(
                        size: 12,
                        color: PColors.ink2,
                        height: 1.5,
                      ),
                      children: [
                        TextSpan(
                          text: l.languageAboutLabel,
                          style: PType.sans(
                            size: 12,
                            weight: FontWeight.w600,
                            color: PColors.ink2,
                          ),
                        ),
                        TextSpan(text: l.languageAboutBody),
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

class _LangGroup extends StatelessWidget {
  final List<(String, bool, Locale?)> items;
  final bool checkbox;
  final void Function(Locale)? onTap;
  const _LangGroup({required this.items, this.checkbox = false, this.onTap});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: pcardDecoration().copyWith(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++)
            InkWell(
              onTap: () {
                final loc = items[i].$3;
                if (loc != null && onTap != null) onTap!(loc);
              },
              child: Container(
                decoration: BoxDecoration(
                  border: i < items.length - 1
                      ? const Border(bottom: BorderSide(color: PColors.border))
                      : null,
                ),
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    if (checkbox)
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: items[i].$2
                              ? PColors.flame
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(6),
                          border: items[i].$2
                              ? null
                              : Border.all(
                                  color: PColors.borderStrong,
                                  width: 1.5,
                                ),
                        ),
                        child: items[i].$2
                            ? Center(
                                child: PIcon.check(
                                  size: 14,
                                  color: PColors.white,
                                ),
                              )
                            : null,
                      )
                    else
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: items[i].$2
                              ? PColors.flame
                              : Colors.transparent,
                          border: Border.all(
                            color: items[i].$2
                                ? PColors.flame
                                : PColors.borderStrong,
                            width: 1.5,
                          ),
                        ),
                        child: items[i].$2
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
                      items[i].$1,
                      style: PType.sans(size: 14, weight: FontWeight.w600),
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

class ScreenAbout extends StatelessWidget {
  const ScreenAbout({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final links = [
      l.aboutLinkTerms,
      l.aboutLinkPrivacy,
      l.aboutLinkAcknowledgements,
      l.aboutLinkTour,
      l.aboutLinkSupport,
    ];
    return PFrame(
      child: Column(
        children: [
          PNav(
            title: l.aboutTitle,
            onBack: () => smartBack(context, fallback: '/account'),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
              children: [
                const Center(child: PelitaMark(size: 56)),
                const SizedBox(height: 14),
                Center(
                  child: Text(
                    'Pelita',
                    style: PType.serif(size: 26, weight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 6),
                Center(child: Text(l.aboutVersionLine, style: PType.eyebrow())),
                const SizedBox(height: 18),
                Center(
                  child: SizedBox(
                    width: 280,
                    child: Text(
                      l.aboutTagline,
                      textAlign: TextAlign.center,
                      style: PType.sans(
                        size: 14,
                        color: PColors.ink2,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  decoration: pcardDecoration().copyWith(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      for (var i = 0; i < links.length; i++)
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            border: i < links.length - 1
                                ? const Border(
                                    bottom: BorderSide(color: PColors.border),
                                  )
                                : null,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  links[i],
                                  style: PType.sans(
                                    size: 14,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              PIcon.chev(color: PColors.mute),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: Text(
                    l.aboutFooter,
                    textAlign: TextAlign.center,
                    style: PType.eyebrow(),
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
