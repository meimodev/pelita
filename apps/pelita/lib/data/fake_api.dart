import 'dart:async';
import 'dart:ui';

import 'package:pelita_shared/pelita_shared.dart';

import 'seed/seed_en.dart' as en;
import 'seed/seed_id.dart' as id;

bool _isId(Locale locale) => locale.languageCode == 'id';

class FakeApi {
  const FakeApi();

  Future<void> _delay([int min = 200, int max = 500]) {
    final ms = min + (max - min) ~/ 2;
    return Future.delayed(Duration(milliseconds: ms));
  }

  Future<List<HomeFeedItem>> getHomeFeed(Locale locale) async {
    await _delay(250, 450);
    return _isId(locale) ? id.homeFeedId : en.homeFeedEn;
  }

  Future<List<PublishedPlan>> getPlans(Locale locale) async {
    await _delay(200, 350);
    final raw = _isId(locale) ? id.seedPastPlansId : en.seedPastPlansEn;
    return raw
        .map(
          (m) => PublishedPlan(
            id: 'seed-${m['date']}',
            theme: m['theme'] as String,
            date: m['date'] as String,
            status: PlanStatus.past,
            elements: const [],
            claimedAsHuman: true,
            publishedAt: DateTime.now().subtract(const Duration(days: 12)),
          ),
        )
        .toList();
  }

  Future<PlanDraft> createPlan({
    required String theme,
    required String audience,
    required String length,
    required Locale locale,
  }) async {
    await _delay(150, 250);
    return PlanDraft(
      id: 'draft-${DateTime.now().millisecondsSinceEpoch}',
      theme: theme,
      audience: audience,
      length: length,
      locale: locale.languageCode,
      createdAt: DateTime.now(),
    );
  }

  Future<List<PlanElement>> getStarterProposal(
    PlanDraft draft,
    Locale locale,
  ) async {
    await _delay(300, 500);
    return _isId(locale) ? id.starterProposalId() : en.starterProposalEn();
  }

  Future<List<PlanElement>> getSwapAlternatives(
    PlanElement element,
    Locale locale,
  ) async {
    await _delay(200, 350);
    return _isId(locale)
        ? id.swapAlternativesId(element.type)
        : en.swapAlternativesEn(element.type);
  }

  Future<PublishedPlan> finalizePlan({
    required PlanDraft draft,
    required List<PlanElement> elements,
    required bool claimedAsHuman,
    required Locale locale,
  }) async {
    await _delay(400, 600);
    return PublishedPlan(
      id: 'plan-${DateTime.now().millisecondsSinceEpoch}',
      theme: draft.theme,
      date: _isId(locale) ? 'Minggu ini' : 'This Sunday',
      status: PlanStatus.ready,
      elements: elements,
      claimedAsHuman: claimedAsHuman,
      publishedAt: DateTime.now(),
    );
  }

  Future<void> signInMock() async {
    await _delay(500, 700);
  }

  String sermonExcerpt(Locale locale) =>
      _isId(locale) ? id.sermonExcerptId : en.sermonExcerptEn;
}

const fakeApi = FakeApi();
