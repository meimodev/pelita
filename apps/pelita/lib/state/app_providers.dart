import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pelita_shared/pelita_shared.dart';

import '../data/fake_api.dart';

// Home feed list per locale. Consumes fake API.
final homeFeedProvider = FutureProvider.family<List<HomeFeedItem>, Locale>(
  (ref, locale) => fakeApi.getHomeFeed(locale),
);

// Plans list (past + ready) per locale. Combines seed past plans with any
// freshly published plans for the current session.
final plansListProvider = FutureProvider.family<List<PublishedPlan>, Locale>((
  ref,
  locale,
) async {
  final seeded = await fakeApi.getPlans(locale);
  final session = ref.watch(publishedPlansProvider);
  return [...session, ...seeded];
});

Future<void> mockSignIn(WidgetRef ref) async {
  await fakeApi.signInMock();
  ref.read(authProvider.notifier).signIn();
}
