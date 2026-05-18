import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/fake_api.dart';
import '../ui/primitives.dart';

class FinalizeClaimDialog extends ConsumerStatefulWidget {
  const FinalizeClaimDialog({super.key});
  @override
  ConsumerState<FinalizeClaimDialog> createState() =>
      _FinalizeClaimDialogState();
}

class _FinalizeClaimDialogState extends ConsumerState<FinalizeClaimDialog> {
  bool _busy = false;

  Future<void> _confirm() async {
    if (_busy) return;
    setState(() => _busy = true);
    final locale = ref.read(localeProvider);
    final draft = ref.read(currentPlanProvider).draft;
    final elements = ref.read(planElementsProvider);
    final nav = Navigator.of(context);
    final router = GoRouter.of(context);
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    if (draft == null) {
      nav.pop();
      return;
    }

    final published = await fakeApi.finalizePlan(
      draft: draft,
      elements: elements,
      claimedAsHuman: true,
      locale: locale,
    );
    ref.read(publishedPlansProvider.notifier).add(published);
    ref.read(currentPlanProvider.notifier).setPublished(published);

    if (!mounted) return;
    nav.pop();
    router.go('/plans');
    messenger.showSnackBar(
      SnackBar(
        content: Text(l.planPublishedSnack),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final elements = ref.watch(planElementsProvider);
    final aiCount = elements.where((e) => e.ai).length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.claimAuthorshipEyebrow, style: PType.eyebrow()),
          const SizedBox(height: 6),
          Text(
            l.claimAuthorshipTitle,
            style: PType.serif(size: 26, weight: FontWeight.w500, height: 1.1),
          ),
          const SizedBox(height: 14),
          Text(
            l.claimAuthorshipBody1,
            style: PType.sans(size: 14, color: PColors.ink2, height: 1.55),
          ),
          const SizedBox(height: 10),
          Text(
            l.claimAuthorshipBody2,
            style: PType.sans(size: 14, color: PColors.ink2, height: 1.55),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: PColors.creamWarm,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: PColors.border),
            ),
            child: Row(
              children: [
                const PTag.ai(),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l.claimAuthorshipAiCount(aiCount),
                    style: PType.sans(
                      size: 13,
                      weight: FontWeight.w600,
                      color: PColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          PBtn(
            label: _busy ? l.publishing : l.iTakeResponsibility,
            block: true,
            height: 52,
            onPressed: _busy ? null : _confirm,
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: _busy ? null : () => Navigator.of(context).pop(),
              child: Text(
                l.backToEdit,
                style: PType.sans(
                  size: 14,
                  weight: FontWeight.w600,
                  color: PColors.mute,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
