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
            height: 36,
            child: Row(
              children: [
                if (back)
                  _CircleBtn(
                    onTap: onBack ?? () => Navigator.of(context).maybePop(),
                    child: PIcon.back(color: PColors.ink),
                  )
                else
                  const SizedBox(width: 36),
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
            const SizedBox(height: 12),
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

class _CircleBtn extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;
  final Color? bg;
  const _CircleBtn({this.onTap, required this.child, this.bg});
  @override
  Widget build(BuildContext context) {
    return Material(
      color: bg ?? Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(width: 36, height: 36, child: Center(child: child)),
      ),
    );
  }
}

class PCircleBtn extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;
  final Color? bg;
  const PCircleBtn({super.key, this.onTap, required this.child, this.bg});
  @override
  Widget build(BuildContext context) =>
      _CircleBtn(onTap: onTap, bg: bg, child: child);
}

// ─── Bottom tab bar ─────────────────────────────────────────────────────────
class PTabBar extends StatelessWidget {
  final String active;
  final ValueChanged<String>? onTab;
  const PTabBar({super.key, this.active = 'home', this.onTab});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final tabs = [
      ('home', l.tabHome, PIcon.home),
      ('plans', l.tabPlans, PIcon.plans),
      ('publish', l.tabPublish, PIcon.publish),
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
    return Material(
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
                style: PType.sans(size: 13, weight: FontWeight.w500, color: fg),
              ),
            ],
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
class PAIThinking extends StatefulWidget {
  final String label;
  const PAIThinking({super.key, this.label = 'Composing your service…'});
  @override
  State<PAIThinking> createState() => _PAIThinkingState();
}

class _PAIThinkingState extends State<PAIThinking>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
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
                    opacity: 0.35 + 0.65 * t,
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
    return InkWell(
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
