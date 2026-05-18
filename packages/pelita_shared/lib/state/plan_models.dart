import '../ui/cards.dart' show ContentType, PlanStatus;
import 'app_state.dart' show PlanElement;

class PlanDraft {
  final String id;
  final String theme;
  final String audience;
  final String length;
  final String locale;
  final DateTime createdAt;
  const PlanDraft({
    required this.id,
    required this.theme,
    required this.audience,
    required this.length,
    required this.locale,
    required this.createdAt,
  });
}

class PublishedPlan {
  final String id;
  final String theme;
  final String date;
  final PlanStatus status;
  final List<PlanElement> elements;
  final bool claimedAsHuman;
  final DateTime publishedAt;
  const PublishedPlan({
    required this.id,
    required this.theme,
    required this.date,
    required this.status,
    required this.elements,
    required this.claimedAsHuman,
    required this.publishedAt,
  });

  String get dur {
    final mins = elements.fold<int>(0, (sum, e) {
      final n = int.tryParse(e.dur.split(' ').first) ?? 0;
      return sum + n;
    });
    return '$mins min';
  }

  String get n => '${elements.length}';
}

class HomeFeedItem {
  final ContentType type;
  final String title;
  final String author;
  final String theme;
  final String len;
  final int ups;
  final bool ai;
  const HomeFeedItem({
    required this.type,
    required this.title,
    required this.author,
    required this.theme,
    required this.len,
    required this.ups,
    this.ai = false,
  });
}
