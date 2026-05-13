import 'package:flutter/material.dart';
import '../ui/primitives.dart';

class ScreenFoundations extends StatelessWidget {
  const ScreenFoundations({super.key});
  @override
  Widget build(BuildContext context) {
    final colors = [
      ('Flame', '#E8A53D', PColors.flame, PColors.night),
      ('Night', '#1A2238', PColors.night, PColors.cream),
      ('Cream', '#FBF7F0', PColors.cream, PColors.ink),
      ('Cream warm', '#F4EDDF', PColors.creamWarm, PColors.ink),
      ('Ink', '#1A1A1A', PColors.ink, PColors.cream),
      ('Mute', '#6F6A60', PColors.mute, PColors.cream),
      ('Sage', '#7A9E7E', PColors.sage, PColors.cream),
      ('Brick', '#B8554B', PColors.brick, PColors.cream),
    ];
    final tags = [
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
      'repentance',
      'community',
      'service',
      'discipleship',
      'holiness',
      'mercy',
      'trust',
      'thanksgiving',
      'surrender',
      'worship',
    ];
    final principles = [
      (
        'Reverent',
        'Not corporate. The tone of a well-made tool used in service of something larger than itself.',
      ),
      (
        'Free without compromise',
        'No paywalls, no premium tier, no ads. Ever.',
      ),
      (
        'AI as assistant',
        'Drafts, not authors. Humans claim, edit, take responsibility.',
      ),
      ('Default silent', 'Notifications are opt-in. We respect attention.'),
    ];
    return Scaffold(
      backgroundColor: PColors.cream,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('VISUAL SYSTEM · V1', style: PType.eyebrow()),
                      const SizedBox(height: 8),
                      Text(
                        'Pelita',
                        style: PType.serif(
                          size: 56,
                          weight: FontWeight.w400,
                          height: 0.95,
                        ),
                      ),
                      const SizedBox(height: 8),
                      RichText(
                        text: TextSpan(
                          style: PType.sans(
                            size: 14,
                            color: PColors.mute,
                            height: 1.5,
                          ),
                          children: [
                            TextSpan(
                              text: 'pelita',
                              style: PType.sans(
                                size: 14,
                                color: PColors.mute,
                              ).copyWith(fontStyle: FontStyle.italic),
                            ),
                            const TextSpan(
                              text:
                                  ' (Bahasa Indonesia) — "oil lamp." Reverent, mobile-first, denomination-neutral. Candlelight in a quiet room.',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    const PelitaMark(size: 56),
                    const SizedBox(width: 16),
                    Container(
                      width: 1,
                      height: 56,
                      color: PColors.borderStrong,
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('PSALM 119:105', style: PType.eyebrow()),
                        Text('"A LAMP TO MY FEET"', style: PType.eyebrow()),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 28),
            Text('PALETTE', style: PType.eyebrow()),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              childAspectRatio: 1.6,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                for (final c in colors)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: c.$3,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          c.$1,
                          style: PType.sans(
                            size: 14,
                            weight: FontWeight.w600,
                            color: c.$4,
                          ),
                        ),
                        Text(
                          c.$2,
                          style: PType.mono(
                            size: 11,
                            color: c.$4.withValues(alpha: 0.75),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 28),
            Text('TYPE', style: PType.eyebrow()),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: pcardDecoration().copyWith(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fraunces',
                    style: PType.serif(
                      size: 44,
                      weight: FontWeight.w400,
                      height: 1.0,
                    ),
                  ),
                  Text('DISPLAY · HEADINGS · 400–500', style: PType.eyebrow()),
                  const Divider(height: 32, color: PColors.border),
                  Text(
                    'Inter',
                    style: PType.sans(size: 22, weight: FontWeight.w500),
                  ),
                  Text(
                    'Body text, interface labels, lists. 400 / 550 / 600.',
                    style: PType.sans(size: 14, color: PColors.ink2),
                  ),
                  const Divider(height: 32, color: PColors.border),
                  Text(
                    'IBM Plex Mono',
                    style: PType.mono(
                      size: 18,
                      weight: FontWeight.w500,
                      color: PColors.ink,
                    ),
                  ),
                  Text(
                    'METADATA · AI RATIONALE · TIMESTAMPS',
                    style: PType.eyebrow(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Text('AI SURFACE', style: PType.eyebrow()),
            const SizedBox(height: 12),
            PAIPanel(
              title: 'Pelita suggests',
              sub: 'Confident, distinct, on a warm tint',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI moments appear on a parchment tint with a marker. Regenerate and edit are primary actions.',
                    style: PType.sans(
                      size: 13,
                      color: PColors.ink2,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: const [
                      PBtn(label: 'Edit', kind: PBtnKind.night, small: true),
                      SizedBox(width: 8),
                      PBtn(
                        label: 'Regenerate',
                        kind: PBtnKind.secondary,
                        small: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Text('BUTTONS', style: PType.eyebrow()),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                const PBtn(label: 'Suggest a starter plan'),
                const PBtn(label: 'Start from blank', kind: PBtnKind.secondary),
                const PBtn(label: 'Publish', kind: PBtnKind.night),
                const PBtn(
                  label: 'Unpublish',
                  kind: PBtnKind.danger,
                  small: true,
                ),
                const PBtn(label: 'Skip', kind: PBtnKind.ghost, small: true),
              ],
            ),
            const SizedBox(height: 28),
            Text('TAGS · CONTROLLED VOCABULARY', style: PType.eyebrow()),
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final t in tags) PTag(t),
                const PTag('Featured', kind: PTagKind.flame),
                const PTag('Theme of the week', kind: PTagKind.night),
                const PTag.ai(),
              ],
            ),
            const SizedBox(height: 28),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              childAspectRatio: 1.5,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                for (final p in principles)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: pcardDecoration().copyWith(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.$1,
                          style: PType.serif(size: 17, weight: FontWeight.w500),
                        ),
                        const SizedBox(height: 6),
                        Expanded(
                          child: Text(
                            p.$2,
                            style: PType.sans(
                              size: 13,
                              color: PColors.mute,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              'SCROLL THE CANVAS → 55 SCREENS ACROSS ONBOARDING · HOME · PLANS · PUBLISH · ACCOUNT · CONTRIBUTE · EDGE CASES · ADMIN',
              style: PType.eyebrow(),
            ),
          ],
        ),
      ),
    );
  }
}
