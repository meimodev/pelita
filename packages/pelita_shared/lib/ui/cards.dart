import 'package:flutter/material.dart';
import '../theme/tokens.dart';
import '../theme/typography.dart';
import 'icons.dart';
import 'primitives.dart';

enum ContentType { sermon, game, song }

Color contentColor(ContentType t) {
  switch (t) {
    case ContentType.sermon:
      return PColors.night;
    case ContentType.game:
      return PColors.sage;
    case ContentType.song:
      return PColors.brick;
  }
}

String contentLabel(ContentType t) {
  switch (t) {
    case ContentType.sermon:
      return 'Sermon';
    case ContentType.game:
      return 'Game';
    case ContentType.song:
      return 'Song';
  }
}

PIcon contentIcon(ContentType t, {double size = 18, Color? color}) {
  switch (t) {
    case ContentType.sermon:
      return PIcon.doc(size: size, color: color);
    case ContentType.game:
      return PIcon.game(size: size, color: color);
    case ContentType.song:
      return PIcon.note(size: size, color: color);
  }
}

class ContentCard extends StatelessWidget {
  final ContentType type;
  final String title;
  final String author;
  final String theme;
  final String len;
  final int ups;
  final bool ai;
  final bool wide;
  final VoidCallback? onTap;
  const ContentCard({
    super.key,
    required this.type,
    required this.title,
    required this.author,
    required this.theme,
    required this.len,
    required this.ups,
    this.ai = false,
    this.wide = false,
    this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: wide ? double.infinity : 240,
      padding: const EdgeInsets.all(14),
      decoration: pcardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: PColors.creamWarm,
                ),
                child: Center(
                  child: contentIcon(type, size: 14, color: contentColor(type)),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${contentLabel(type)} · $len'.toUpperCase(),
                  style: PType.eyebrow(),
                ),
              ),
              if (ai) const PTag.ai(),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: PType.serif(size: 18, weight: FontWeight.w500, height: 1.2),
          ),
          const SizedBox(height: 10),
          Row(children: [PTag(theme)]),
          const SizedBox(height: 10),
          Row(
            children: [
              PAvatar(name: author, size: 22, tone: PAvatarTone.cream),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  author,
                  style: PType.sans(size: 12, color: PColors.ink2),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              PIcon.thumb(size: 14, color: PColors.mute),
              const SizedBox(width: 4),
              Text('$ups', style: PType.sans(size: 12, color: PColors.mute)),
            ],
          ),
        ],
      ),
    );
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(PRadii.lg),
        onTap: onTap,
        child: card,
      ),
    );
  }
}

enum PlanStatus { draft, ready, live, past }

class PlanCard extends StatelessWidget {
  final String date;
  final String theme;
  final PlanStatus status;
  final String n;
  final String dur;
  final bool shared;
  final VoidCallback? onTap;
  const PlanCard({
    super.key,
    required this.date,
    required this.theme,
    required this.status,
    required this.n,
    required this.dur,
    this.shared = false,
    this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    Color stateColor;
    String stateLabel;
    switch (status) {
      case PlanStatus.draft:
        stateColor = PColors.flameDeep;
        stateLabel = 'Draft';
        break;
      case PlanStatus.ready:
        stateColor = const Color(0xFF3F6B47);
        stateLabel = 'Ready';
        break;
      case PlanStatus.live:
        stateColor = PColors.brick;
        stateLabel = 'Live';
        break;
      case PlanStatus.past:
        stateColor = PColors.mute;
        stateLabel = 'Past';
        break;
    }
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(PRadii.lg),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: pcardDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(date.toUpperCase(), style: PType.eyebrow()),
                ),
                Text(
                  stateLabel.toUpperCase(),
                  style: PType.mono(
                    size: 10,
                    weight: FontWeight.w700,
                    color: stateColor,
                    letterSpacing: 0.12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              theme,
              style: PType.serif(
                size: 20,
                weight: FontWeight.w500,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                PIcon.plans(size: 14, color: PColors.mute),
                const SizedBox(width: 4),
                Text(
                  '$n elements',
                  style: PType.sans(size: 12, color: PColors.mute),
                ),
                const SizedBox(width: 12),
                PIcon.clock(size: 14, color: PColors.mute),
                const SizedBox(width: 4),
                Text(dur, style: PType.sans(size: 12, color: PColors.mute)),
                if (shared) const Spacer(),
                if (shared)
                  SizedBox(
                    height: 22,
                    width: 42,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: List.generate(3, (i) {
                        return Positioned(
                          left: i * 12.0,
                          top: 2,
                          child: Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: PColors.creamWarm,
                              border: Border.all(
                                color: PColors.white,
                                width: 1.5,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              ['EM', 'BN', 'RH'][i],
                              style: PType.sans(
                                size: 8,
                                weight: FontWeight.w600,
                                color: PColors.night,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                if (shared) const SizedBox(width: 36),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
