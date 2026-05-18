import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme/tokens.dart';
import '../theme/typography.dart';
import 'icons.dart';

// ─── Frame base ─────────────────────────────────────────────────────────────
// Platform-agnostic frame. Mobile wraps this with SafeArea; web wraps with a
// width-constrained container. Provides background + default text style only.
class PFrameBase extends StatelessWidget {
  final Widget child;
  final bool dark;
  const PFrameBase({super.key, required this.child, this.dark = false});
  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.canvas,
      color: dark ? PColors.liveBg : PColors.cream,
      child: DefaultTextStyle(
        style: PType.sans(size: 15, color: dark ? PColors.cream : PColors.ink),
        child: child,
      ),
    );
  }
}

// ─── Top nav bar ────────────────────────────────────────────────────────────
class PNav extends StatelessWidget {
  final String title;
  final bool back;
  final bool large;
  final String? eyebrow;
  final List<Widget> trailing;
  final VoidCallback? onBack;
  const PNav({
    super.key,
    required this.title,
    this.back = true,
    this.large = true,
    this.eyebrow,
    this.trailing = const [],
    this.onBack,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(18, 6, 18, large ? 8 : 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 44,
            child: Row(
              children: [
                if (back)
                  _CircleBtn(
                    onTap: onBack ?? () => Navigator.of(context).maybePop(),
                    semanticLabel: AppLocalizations.of(context).a11yBack,
                    child: PIcon.back(color: PColors.ink),
                  )
                else
                  const SizedBox(width: 44),
                Expanded(
                  child: Center(
                    child: !large
                        ? Text(
                            title,
                            style: PType.sans(
                              size: 15,
                              weight: FontWeight.w600,
                              color: PColors.ink,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
                Row(mainAxisSize: MainAxisSize.min, children: trailing),
              ],
            ),
          ),
          if (large) ...[
            const SizedBox(height: 8),
            if (eyebrow != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(eyebrow!.toUpperCase(), style: PType.eyebrow()),
              ),
            Text(
              title,
              style: PType.serif(
                size: 30,
                weight: FontWeight.w500,
                height: 1.05,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Minimal detail-screen top bar: back chevron + optional trailing actions.
// Replaces the `Padding(8,8,8,0) > Row > PCircleBtn` mini-header copied across
// sermon/game/song/author/editor screens.
class PDetailBar extends StatelessWidget {
  final VoidCallback? onBack;
  final List<Widget> trailing;
  final Widget? center;
  const PDetailBar({
    super.key,
    this.onBack,
    this.trailing = const [],
    this.center,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(PSpace.sm, PSpace.sm, PSpace.sm, 0),
      child: Row(
        children: [
          PCircleBtn(
            onTap: onBack ?? () => Navigator.of(context).maybePop(),
            semanticLabel: AppLocalizations.of(context).a11yBack,
            child: PIcon.back(color: PColors.ink),
          ),
          if (center != null)
            Expanded(child: Center(child: center!))
          else
            const Spacer(),
          ...trailing,
        ],
      ),
    );
  }
}

class _CircleBtn extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;
  final Color? bg;
  final String? semanticLabel;
  const _CircleBtn({
    this.onTap,
    required this.child,
    this.bg,
    this.semanticLabel,
  });
  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      child: SizedBox(
        width: 44,
        height: 44,
        child: Center(
          child: Material(
            color: bg ?? Colors.transparent,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onTap,
              child: SizedBox(
                width: 36,
                height: 36,
                child: Center(child: child),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PCircleBtn extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;
  final Color? bg;
  final String? semanticLabel;
  const PCircleBtn({
    super.key,
    this.onTap,
    required this.child,
    this.bg,
    this.semanticLabel,
  });
  @override
  Widget build(BuildContext context) => _CircleBtn(
    onTap: onTap,
    bg: bg,
    semanticLabel: semanticLabel,
    child: child,
  );
}

// ─── Bottom tab bar ─────────────────────────────────────────────────────────
class PTabBar extends StatelessWidget {
  final String active;
  final ValueChanged<String>? onTab;
  final bool showPublish;
  const PTabBar({
    super.key,
    this.active = 'home',
    this.onTab,
    this.showPublish = true,
  });
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final tabs = [
      ('home', l.tabHome, PIcon.home),
      ('plans', l.tabPlans, PIcon.plans),
      if (showPublish) ('publish', l.tabPublish, PIcon.publish),
      ('account', l.tabAccount, PIcon.account),
    ];
    return Container(
      height: 64 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.only(
        top: 8,
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: PColors.cream.withValues(alpha: 0.92),
        border: const Border(
          top: BorderSide(color: PColors.border, width: 0.5),
        ),
      ),
      child: Row(
        children: tabs.map((t) {
          final isActive = active == t.$1;
          final color = isActive ? PColors.flameDeep : PColors.mute;
          return Expanded(
            child: Semantics(
              button: true,
              selected: isActive,
              label: t.$2,
              excludeSemantics: true,
              child: InkWell(
                onTap: () => onTab?.call(t.$1),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    t.$3(size: 22, color: color),
                    const SizedBox(height: 3),
                    Text(
                      t.$2,
                      style: PType.sans(
                        size: 10,
                        weight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─── Button ─────────────────────────────────────────────────────────────────
enum PBtnKind { primary, secondary, night, ghost, danger }

class PBtn extends StatelessWidget {
  final String? label;
  final Widget? child;
  final Widget? icon;
  final VoidCallback? onPressed;
  final PBtnKind kind;
  final bool block;
  final bool small;
  final double? height;
  const PBtn({
    super.key,
    this.label,
    this.child,
    this.icon,
    this.onPressed,
    this.kind = PBtnKind.primary,
    this.block = false,
    this.small = false,
    this.height,
  });
  @override
  Widget build(BuildContext context) {
    final h = height ?? (small ? 38.0 : 48.0);
    final padding = EdgeInsets.symmetric(horizontal: small ? 14 : 22);
    Color bg;
    Color fg;
    Border? border;
    List<BoxShadow>? shadow;
    switch (kind) {
      case PBtnKind.primary:
        bg = PColors.flame;
        fg = PColors.night;
        shadow = PShadows.flame;
        break;
      case PBtnKind.secondary:
        bg = Colors.transparent;
        fg = PColors.ink;
        border = Border.all(color: PColors.borderStrong, width: 1.5);
        break;
      case PBtnKind.night:
        bg = PColors.night;
        fg = PColors.cream;
        break;
      case PBtnKind.ghost:
        bg = Colors.transparent;
        fg = PColors.ink2;
        break;
      case PBtnKind.danger:
        bg = Colors.transparent;
        fg = PColors.brick;
        border = Border.all(color: PColors.brick, width: 1.5);
        break;
    }
    final content = Row(
      mainAxisSize: block ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          IconTheme(
            data: IconThemeData(color: fg, size: 16),
            child: icon!,
          ),
          const SizedBox(width: 8),
        ],
        if (child != null)
          child!
        else
          Text(
            label ?? '',
            style: PType.sans(
              size: small ? 14 : 15,
              weight: FontWeight.w600,
              color: fg,
            ),
          ),
      ],
    );
    final w = AnimatedContainer(
      duration: const Duration(milliseconds: 100),
      height: h,
      padding: padding,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(PRadii.pill),
        border: border,
        boxShadow: shadow,
      ),
      child: Center(child: content),
    );
    return block
        ? SizedBox(
            width: double.infinity,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(PRadii.pill),
                onTap: onPressed,
                child: w,
              ),
            ),
          )
        : Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(PRadii.pill),
              onTap: onPressed,
              child: w,
            ),
          );
  }
}

// Mini pill button used in toolbars
class PBtnMini extends StatelessWidget {
  final String label;
  final Widget? icon;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? bg;
  final Color? borderColor;
  const PBtnMini({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.color,
    this.bg,
    this.borderColor,
  });
  @override
  Widget build(BuildContext context) {
    final fg = color ?? PColors.ink2;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(PRadii.pill),
        child: Container(
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: bg ?? PColors.creamWarm,
            border: Border.all(color: borderColor ?? PColors.border),
            borderRadius: BorderRadius.circular(PRadii.pill),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                IconTheme(
                  data: IconThemeData(color: fg, size: 14),
                  child: icon!,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: PType.sans(size: 12, weight: FontWeight.w600, color: fg),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Tag ────────────────────────────────────────────────────────────────────
enum PTagKind { neutral, flame, night, outline, ai }

class PTag extends StatelessWidget {
  final String label;
  final PTagKind kind;
  const PTag(this.label, {super.key, this.kind = PTagKind.neutral});

  const PTag.ai({super.key}) : label = 'AI-assisted', kind = PTagKind.ai;

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    Border? border;
    TextStyle style;
    switch (kind) {
      case PTagKind.flame:
        bg = PColors.flameWash;
        fg = PColors.flameDeep;
        style = PType.sans(size: 12, weight: FontWeight.w500, color: fg);
        break;
      case PTagKind.night:
        bg = PColors.night;
        fg = PColors.cream;
        style = PType.sans(size: 12, weight: FontWeight.w500, color: fg);
        break;
      case PTagKind.outline:
        bg = Colors.transparent;
        fg = PColors.ink2;
        border = Border.all(color: PColors.borderStrong);
        style = PType.sans(size: 12, weight: FontWeight.w500, color: fg);
        break;
      case PTagKind.ai:
        bg = PColors.flameWash;
        fg = PColors.flameDeep;
        style = PType.mono(
          size: 11,
          weight: FontWeight.w600,
          color: fg,
          letterSpacing: 0.02,
        );
        break;
      case PTagKind.neutral:
        bg = PColors.creamWarm;
        fg = PColors.ink2;
        style = PType.sans(size: 12, weight: FontWeight.w500, color: fg);
        break;
    }
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: bg,
        border: border,
        borderRadius: BorderRadius.circular(PRadii.pill),
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (kind == PTagKind.ai) ...[
            PIcon.spark(size: 10, color: fg),
            const SizedBox(width: 4),
          ],
          Text(kind == PTagKind.ai ? 'AI-ASSISTED' : label, style: style),
        ],
      ),
    );
  }
}

// ─── Chip (selectable pill, used as filter / option) ────────────────────────
class PChip extends StatelessWidget {
  final String label;
  final bool active;
  final Widget? icon;
  final VoidCallback? onTap;
  final Color? color;
  const PChip(
    this.label, {
    super.key,
    this.active = false,
    this.icon,
    this.onTap,
    this.color,
  });
  @override
  Widget build(BuildContext context) {
    final fg = active ? PColors.cream : (color ?? PColors.ink2);
    final bg = active ? PColors.night : PColors.white;
    final borderC = active ? PColors.night : PColors.border;
    return Semantics(
      button: true,
      selected: active,
      label: label,
      excludeSemantics: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(PRadii.pill),
          child: Container(
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: bg,
              border: Border.all(color: borderC, width: 1.5),
              borderRadius: BorderRadius.circular(PRadii.pill),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  IconTheme(
                    data: IconThemeData(color: fg, size: 12),
                    child: icon!,
                  ),
                  const SizedBox(width: 6),
                ],
                Text(
                  label,
                  style: PType.sans(
                    size: 13,
                    weight: FontWeight.w500,
                    color: fg,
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

// ─── Avatar (initial-based) ─────────────────────────────────────────────────
enum PAvatarTone { flame, night, sage, cream }

class PAvatar extends StatelessWidget {
  final String name;
  final double size;
  final PAvatarTone tone;
  const PAvatar({
    super.key,
    required this.name,
    this.size = 36,
    this.tone = PAvatarTone.flame,
  });
  @override
  Widget build(BuildContext context) {
    final parts = name.trim().split(RegExp(r'\s+'));
    final init = parts.isEmpty
        ? '·'
        : parts.map((p) => p.isEmpty ? '' : p[0]).take(2).join().toUpperCase();
    Color bg;
    Color fg;
    switch (tone) {
      case PAvatarTone.night:
        bg = PColors.night;
        fg = PColors.cream;
        break;
      case PAvatarTone.sage:
        bg = PColors.sageWash;
        fg = PColors.sageDeep;
        break;
      case PAvatarTone.cream:
        bg = PColors.creamWarm;
        fg = PColors.night;
        break;
      case PAvatarTone.flame:
        bg = PColors.flameWash;
        fg = PColors.flameDeep;
        break;
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: bg),
      alignment: Alignment.center,
      child: Text(
        init,
        style: PType.sans(
          size: size * 0.36,
          weight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }
}

// ─── AI panel (warm tint, marker + content) ─────────────────────────────────
class PAIPanel extends StatelessWidget {
  final String title;
  final String? sub;
  final Widget child;
  final Widget? footer;
  const PAIPanel({
    super.key,
    required this.title,
    this.sub,
    required this.child,
    this.footer,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF8F0DE), Color(0xFFF2E6CB)],
        ),
        border: Border.all(color: const Color(0xFFE4D2A4)),
        borderRadius: BorderRadius.circular(PRadii.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: PColors.night,
                ),
                child: Center(
                  child: PIcon.spark(color: PColors.flame, size: 14),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title.toUpperCase(),
                      style: PType.mono(
                        size: 11,
                        color: PColors.flameDeep,
                        weight: FontWeight.w600,
                        letterSpacing: 0.10,
                      ),
                    ),
                    if (sub != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: Text(
                          sub!,
                          style: PType.sans(size: 12, color: PColors.ink2),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          child,
          if (footer != null) ...[const SizedBox(height: 8), footer!],
        ],
      ),
    );
  }
}

// ─── AI thinking (3 pulse dots) ─────────────────────────────────────────────
// Label is required to keep this widget locale-agnostic; callers pass the
// AppLocalizations string (e.g. `l.aiComposingService`).
class PAIThinking extends StatefulWidget {
  final String label;
  const PAIThinking({super.key, required this.label});
  @override
  State<PAIThinking> createState() => _PAIThinkingState();
}

class _PAIThinkingState extends State<PAIThinking>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  bool _reduced = false;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce == _reduced) return;
    _reduced = reduce;
    if (reduce) {
      _c.stop();
      _c.value = 0.5;
    } else {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      label: widget.label,
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, _) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(3, (i) {
                    final phase = (_c.value - i * 0.12) % 1.0;
                    final t = (phase < 0.5 ? phase * 2 : (1 - phase) * 2);
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Opacity(
                        opacity: _reduced ? 0.7 : 0.35 + 0.65 * t,
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: PColors.flame,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(width: 10),
                Text(
                  widget.label,
                  style: PType.sans(size: 13, color: PColors.mute),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ─── Section header ─────────────────────────────────────────────────────────
class PSection extends StatelessWidget {
  final String title;
  final String? eyebrow;
  final Widget? action;
  final Widget child;
  final EdgeInsetsGeometry padding;
  const PSection({
    super.key,
    required this.title,
    this.eyebrow,
    this.action,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(18, 20, 18, 0),
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (eyebrow != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(eyebrow!.toUpperCase(), style: PType.eyebrow()),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: PType.serif(size: 22, weight: FontWeight.w500),
                ),
              ),
              ?action,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

// ─── Eyebrow label (mono, uppercase) ────────────────────────────────────────
class PEyebrow extends StatelessWidget {
  final String text;
  final Color? color;
  const PEyebrow(this.text, {super.key, this.color});
  @override
  Widget build(BuildContext context) => Text(
    text.toUpperCase(),
    style: PType.eyebrow(color: color ?? PColors.mute),
  );
}

// ─── Generic info row ───────────────────────────────────────────────────────
class PRow extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool last;
  final bool dense;
  final Color? titleColor;
  final Color? bgColor;
  const PRow({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.last = false,
    this.dense = false,
    this.titleColor,
    this.bgColor,
  });
  @override
  Widget build(BuildContext context) {
    final inkwell = InkWell(
      onTap: onTap,
      child: Container(
        padding: dense
            ? const EdgeInsets.symmetric(horizontal: 16, vertical: 10)
            : const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bgColor ?? PColors.white,
          border: last
              ? null
              : const Border(bottom: BorderSide(color: PColors.border)),
        ),
        child: Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 12)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: PType.sans(
                      size: 15,
                      weight: FontWeight.w600,
                      color: titleColor ?? PColors.ink,
                    ),
                  ),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        subtitle!,
                        style: PType.sans(size: 13, color: PColors.mute),
                      ),
                    ),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
    if (onTap == null) return inkwell;
    return Semantics(button: true, child: inkwell);
  }
}

// ─── List row (icon tile + title + sub + trailing) ──────────────────────────
// Replaces the repeated "36×36 tile + serif title + mute sub + chev" idiom
// scattered across publish drafts, plans rows, home browse cards, add-to-plan
// sheet rows, type picker rows, and sermon-start option rows.
class PListRow extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? sub;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool ai;
  final bool serifTitle;
  final bool subEyebrow;
  final Color? borderColor;
  final Color? bgColor;
  final EdgeInsetsGeometry padding;
  const PListRow({
    super.key,
    this.leading,
    required this.title,
    this.sub,
    this.trailing,
    this.onTap,
    this.ai = false,
    this.serifTitle = true,
    this.subEyebrow = false,
    this.borderColor,
    this.bgColor,
    this.padding = const EdgeInsets.all(PSpace.lg - 2),
  });
  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: pcardDecoration(
        bg: bgColor,
        borderColor: borderColor,
      ).copyWith(borderRadius: BorderRadius.circular(PRadii.md + 2)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: PSpace.md)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: serifTitle
                            ? PType.serif(size: 17, weight: FontWeight.w500)
                            : PType.sans(size: 15, weight: FontWeight.w600),
                      ),
                    ),
                    if (ai) ...[
                      const SizedBox(width: PSpace.sm - 2),
                      const PTag.ai(),
                    ],
                  ],
                ),
                if (sub != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      sub!,
                      style: subEyebrow
                          ? PType.eyebrow()
                          : PType.sans(size: 12, color: PColors.mute),
                    ),
                  ),
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: PSpace.sm),
            trailing!,
          ],
        ],
      ),
    );
    if (onTap == null) return card;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(PRadii.md + 2),
      child: card,
    );
  }
}

// Square icon tile used inside PListRow.leading. Cream-warm by default.
class PIconTile extends StatelessWidget {
  final Widget child;
  final double size;
  final Color? bg;
  final double radius;
  const PIconTile({
    super.key,
    required this.child,
    this.size = 36,
    this.bg,
    this.radius = PRadii.sm + 2,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg ?? PColors.creamWarm,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Center(child: child),
    );
  }
}

// ─── Common card decoration ─────────────────────────────────────────────────
BoxDecoration pcardDecoration({Color? bg, Color? borderColor}) {
  return BoxDecoration(
    color: bg ?? PColors.white,
    borderRadius: BorderRadius.circular(PRadii.lg),
    border: Border.all(color: borderColor ?? PColors.border),
    boxShadow: PShadows.sm,
  );
}

// ─── Pill divider ornament ──────────────────────────────────────────────────
class POrnament extends StatelessWidget {
  final String label;
  const POrnament(this.label, {super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 18, height: 1, color: PColors.borderStrong),
        const SizedBox(width: 8),
        Text(label.toUpperCase(), style: PType.eyebrow()),
        const SizedBox(width: 8),
        Container(width: 18, height: 1, color: PColors.borderStrong),
      ],
    );
  }
}

// ─── Modal sheet + dialog presentation ──────────────────────────────────────
class PSheet {
  PSheet._();

  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    bool draggableScrollable = false,
    List<double> snapSizes = const [0.5, 0.9],
    double initialSize = 0.5,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      enableDrag: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      barrierColor: PColors.night.withValues(alpha: 0.45),
      builder: (ctx) {
        if (draggableScrollable) {
          return DraggableScrollableSheet(
            initialChildSize: initialSize,
            minChildSize: snapSizes.first,
            maxChildSize: snapSizes.last,
            snap: true,
            snapSizes: snapSizes,
            expand: false,
            builder: (_, scrollController) => _PSheetShell(
              child: SingleChildScrollView(
                controller: scrollController,
                child: builder(ctx),
              ),
            ),
          );
        }
        return _PSheetShell(child: builder(ctx));
      },
    );
  }

  static Future<T?> showCenter<T>(
    BuildContext context, {
    required WidgetBuilder builder,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: true,
      barrierColor: PColors.night.withValues(alpha: 0.55),
      builder: (ctx) => Dialog(
        insetPadding: const EdgeInsets.all(20),
        backgroundColor: PColors.cream,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: builder(ctx),
      ),
    );
  }
}

class _PSheetShell extends StatelessWidget {
  final Widget child;
  const _PSheetShell({required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: PColors.cream,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
          Flexible(child: child),
        ],
      ),
    );
  }
}
