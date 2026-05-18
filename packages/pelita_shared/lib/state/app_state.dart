import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'plan_models.dart';

// App locale. Default Indonesian.
final localeProvider = StateProvider<Locale>((_) => const Locale('id'));

class AuthState {
  final bool signedIn;
  const AuthState({required this.signedIn});
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState(signedIn: false));
  void toggle() => state = AuthState(signedIn: !state.signedIn);
  void signIn() => state = const AuthState(signedIn: true);
  void signOut() => state = const AuthState(signedIn: false);
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (_) => AuthNotifier(),
);

// AI thinking step progression for the AIThinking screen
class AIThinkingState {
  final int doneStepCount;
  const AIThinkingState(this.doneStepCount);
}

class AIThinkingNotifier extends StateNotifier<AIThinkingState> {
  AIThinkingNotifier() : super(const AIThinkingState(0));
  void advance() {
    if (state.doneStepCount < 5) {
      state = AIThinkingState(state.doneStepCount + 1);
    }
  }

  void reset() => state = const AIThinkingState(0);
}

final aiThinkingProvider =
    StateNotifierProvider<AIThinkingNotifier, AIThinkingState>(
      (_) => AIThinkingNotifier(),
    );

// Plan element list for reorder + editor screens
class PlanElement {
  final String type; // song | game | sermon | prayer
  final String time;
  final String dur;
  final String title;
  final String sub;
  final bool ai;
  final bool swapped;
  final String? missing;
  const PlanElement({
    required this.type,
    required this.time,
    required this.dur,
    required this.title,
    required this.sub,
    this.ai = false,
    this.swapped = false,
    this.missing,
  });

  PlanElement copyWith({String? time, String? title, String? sub}) =>
      PlanElement(
        type: type,
        time: time ?? this.time,
        dur: dur,
        title: title ?? this.title,
        sub: sub ?? this.sub,
        ai: ai,
        swapped: swapped,
        missing: missing,
      );
}

class PlanElementsNotifier extends StateNotifier<List<PlanElement>> {
  PlanElementsNotifier()
    : super(const [
        PlanElement(
          type: 'song',
          time: '09:00',
          dur: '4 min',
          title: 'Pelita kaki ku',
          sub: 'Ayu Wijaya · Key of G',
          ai: true,
        ),
        PlanElement(
          type: 'game',
          time: '09:04',
          dur: '12 min',
          title: 'Whispers across the room',
          sub: 'Ruth Halim · Medium energy',
          ai: true,
          swapped: true,
        ),
        PlanElement(
          type: 'sermon',
          time: '09:16',
          dur: '18 min',
          title: 'Held in his hand',
          sub: 'Pdt. Surya · Romans 8',
          missing: 'Notes empty',
        ),
        PlanElement(
          type: 'prayer',
          time: '09:34',
          dur: '2 min',
          title: 'A blessing to take home',
          sub: 'Pelita-drafted · editable',
          ai: true,
        ),
      ]);

  void reorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex -= 1;
    final list = [...state];
    final item = list.removeAt(oldIndex);
    list.insert(newIndex, item);
    state = list;
  }

  void loadFromProposal(List<PlanElement> elements) {
    state = List.of(elements);
  }

  void replaceAt(int index, PlanElement next) {
    if (index < 0 || index >= state.length) return;
    final list = [...state];
    list[index] = next;
    state = list;
  }

  void clear() {
    state = const [];
  }
}

final planElementsProvider =
    StateNotifierProvider<PlanElementsNotifier, List<PlanElement>>(
      (_) => PlanElementsNotifier(),
    );

// Live mode timer
class LiveTimerNotifier extends StateNotifier<Duration> {
  LiveTimerNotifier() : super(const Duration(minutes: 4, seconds: 38));
}

final liveTimerProvider = StateNotifierProvider<LiveTimerNotifier, Duration>(
  (_) => LiveTimerNotifier(),
);

// Tweaks panel-style preference: accent and font pair (parked for future, kept simple)
final accentProvider = StateProvider<String>((_) => 'flame');

// In-flight plan draft being authored. Cleared via reset gesture / new plan start.
class CurrentPlanState {
  final PlanDraft? draft;
  final PublishedPlan? published;
  const CurrentPlanState({this.draft, this.published});

  CurrentPlanState copyWith({PlanDraft? draft, PublishedPlan? published}) =>
      CurrentPlanState(
        draft: draft ?? this.draft,
        published: published ?? this.published,
      );
}

class CurrentPlanNotifier extends StateNotifier<CurrentPlanState> {
  CurrentPlanNotifier() : super(const CurrentPlanState());
  void setDraft(PlanDraft draft) => state = CurrentPlanState(draft: draft);
  void setPublished(PublishedPlan plan) =>
      state = state.copyWith(published: plan);
  void clear() => state = const CurrentPlanState();
}

final currentPlanProvider =
    StateNotifierProvider<CurrentPlanNotifier, CurrentPlanState>(
      (_) => CurrentPlanNotifier(),
    );

// Plans tab list: published plans the user has finalized this session.
class PublishedPlansNotifier extends StateNotifier<List<PublishedPlan>> {
  PublishedPlansNotifier() : super(const []);
  void seed(List<PublishedPlan> plans) => state = List.of(plans);
  void add(PublishedPlan plan) => state = [plan, ...state];
  void clear() => state = const [];
}

final publishedPlansProvider =
    StateNotifierProvider<PublishedPlansNotifier, List<PublishedPlan>>(
      (_) => PublishedPlansNotifier(),
    );
