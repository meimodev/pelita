# Pelita MVP Prototype — Demo Plan

Living document. Check items as implemented. Source plan: `~/.claude/plans/im-gonna-need-to-cozy-ember.md`.

## Context

Working prototype on physical phone for 3–5 min presentation to **pastors / church leaders**, ~1–2 week window. Audience must walk away believing: "I could plan Sunday's service in minutes with this, in Bahasa, without hype." Codebase audit found golden-path scaffold already exists (router wires `/plans/new → thinking → proposal → editor → finalize → live`; providers exist for AI thinking, plan elements, live timer). MVP work = polish + gap-fill + seed content, not greenfield.

## Locked decisions

- Audience: pastors. Tone > feature count.
- Surface: physical phone live, screen-mirrored.
- Backend: local fake API + seeded fixtures. No network at runtime.
- AI: fully faked (scripted PAIThinking → preloaded outputs).
- Language: ID primary, EN toggle once. Both ID + EN content seeded.
- Roles: anonymous → sign-in → authenticated. One-tap mock "Continue with Google".
- Claim-as-human: badges stay ON, user claims responsibility (spec line 60).
- Onboarding: full welcome carousel as scripted opener.
- Out of scope: contributor role, publish flow, browse/favorite/follow, web app, real auth/backend/AI, deep-link share, archive logic.

## Demo narrative (~4 min)

1. Cold launch → Welcome carousel (ID).
2. Land on Home as anonymous.
3. Tap save → sign-in modal → "Continue with Google" mock → authenticated.
4. Plans tab → "+" new plan → theme ("Pengharapan di tengah badai" / "Hope in the storm"), audience, length.
5. AI thinking pulse, 5 steps, ~3.5s.
6. Starter proposal: 4–6 elements with `PTag.ai()` badges + "why this was picked".
7. Swap one song via `PSheet`.
8. Finalize → Claim-as-human dialog → "Saya bertanggung jawab".
9. Plans list shows new card, status `ready`.
10. Tap "Go live" → `ScreenLiveMode` (liveBg, big timer, cues).
11. Account → EN toggle → list re-renders in EN content → toggle back. ~15s.

## Scope

**In:** welcome carousel polished, anon home with ID seed, sign-in mock modal, full plan-build flow, claim-as-human dialog, live mode bound to created plan, ID/EN content toggle, fake API single source of truth, hidden reset gesture.

**Out:** `contribute.dart`, `edge.dart`, `foundations.dart`, `publish.dart` flows (hide tabs if leaking). Real auth/backend/AI/share/notifs. Web app. Archive logic. Deep a11y pass for `night` on `liveBg`.

## Work breakdown (~10 days solo)

### Day 1 — Fake API + seed fixtures ✅
- [x] New `apps/pelita/lib/data/models.dart` — `PlanDraft`, `PublishedPlan`, `HomeFeedItem` value types (extracted from fake_api scope; consumed by providers in Day 2).
- [x] New `apps/pelita/lib/data/fake_api.dart` — async fixture-backed API. Methods: `getHomeFeed(locale)`, `getPlans(locale)`, `createPlan(theme, audience, length, locale)`, `getStarterProposal(draft, locale)`, `getSwapAlternatives(element, locale)`, `finalizePlan(...)`, `signInMock()`. 150–700ms delays. Exports const `fakeApi` singleton.
- [x] New `apps/pelita/lib/data/seed/seed_id.dart` — ID home feed (6 items), starter proposal (5 elements), swap alternatives per type (song/game/sermon/prayer), sermon excerpt, past plans.
- [x] New `apps/pelita/lib/data/seed/seed_en.dart` — EN parallel fixtures.
- Reuse `PlanElement` + `ContentType` + `PlanStatus` from shared barrel `package:pelita_shared/pelita_shared.dart`.
- `dart analyze lib/data/` → clean.

### Day 2 — Provider rewrite to consume fake API ✅
- [x] Models lifted to `packages/pelita_shared/lib/state/plan_models.dart` and re-exported via barrel (avoids app→shared dep cycle). `apps/pelita/lib/data/models.dart` deleted; seed + fake_api repointed.
- [x] `PlanElementsNotifier.loadFromProposal(List<PlanElement>)` added (+ `replaceAt`, `clear`). Hardcoded const seed kept for now so editor screens still render until Day 4 wires hydration.
- [x] `currentPlanProvider` (`CurrentPlanState { draft, published }`) added to shared `app_state.dart`.
- [x] `publishedPlansProvider` (List<PublishedPlan> session list) added to shared `app_state.dart`.
- [x] `homeFeedProvider` (FutureProvider.family<List<HomeFeedItem>, Locale>) added in **`apps/pelita/lib/state/app_providers.dart`** — lives app-side so it can consume fake API without inverting the shared dep. Also exposes `plansListProvider` (FutureProvider.family) merging session + seeded past plans, and `mockSignIn(WidgetRef)` helper wiring `fakeApi.signInMock()` → `authProvider.signIn()`.
- `melos run analyze` → clean across all 3 packages.

### Day 3 — Anonymous Home + sign-in gate ✅
- [x] `AuthNotifier` default flipped to `signedIn: false` so cold-launch lands on anon home after welcome carousel.
- [x] `ScreenHomeAnon` converted to `ConsumerWidget`; trending row hydrated from `homeFeedProvider(locale)` with loading/error/data states. First 3 items render as `ContentCard`.
- [x] Trending card `onTap` opens `PSheet.show(... SignInSheet ...)` — the gated-action trigger.
- [x] Hero + featured copy i18n'd (`anonHeroQuestion`, `anonFeaturedTitle`, `anonFeaturedSub`).
- [x] `SignInSheet` rewritten as `ConsumerStatefulWidget`. Both buttons call `mockSignIn(ref)` → ~600ms spinner → modal dismisses + `authProvider.signIn()`. i18n'd via `signInToContinue`, `signInBenefits`, `continueWithApple`, `continueWithGoogle`, `signingIn`, `signInTerms`. New `_MiniSpinner` helper.
- [x] `ScreenOnboarding` Skip + final CTA now `context.go('/home')` (no longer opens SignInSheet).
- [x] ARB keys added to both `app_en.arb` + `app_id.arb`. l10n regenerated.
- `melos run analyze` clean across all 3 packages.

### Day 4 — Plan setup → thinking → proposal wiring ✅
- [x] `ScreenNewPlanSetup` → `ConsumerWidget`. "Draft with Pelita" CTA calls `fakeApi.createPlan(theme=l.demoSampleTheme, audience='Adults', length='30 min', locale)` → `currentPlanProvider.setDraft(...)` → push `/plans/new/thinking`. Theme display also uses `l.demoSampleTheme` so EN/ID flip applies pre-submit.
- [x] `_ScreenAIThinkingState`: when 5-step pulse completes, calls `fakeApi.getStarterProposal(draft, locale)` then `planElementsProvider.loadFromProposal(elements)` before nav to `/plans/new/proposal`. Defensive fallback if draft missing.
- [x] `PAIThinking` step labels already bound to existing ARB keys 252–256 — verified, no change needed.
- [x] `ScreenStarterProposal` → `ConsumerWidget`. Renders elements from `planElementsProvider` with `PTag.ai()` on AI-flagged ones. Header pulled from `currentPlanProvider.draft.theme`. Date/duration/rationale moved to ARB (`proposalDateLine`, `proposalDur`, `proposalRationale`) — flip with locale.
- [x] ARB +4 keys EN/ID; l10n regen.
- `melos run analyze` clean.

### Day 5 — Swap path + editor polish ✅
- [x] `SwapSheet` rewritten as `ConsumerStatefulWidget` taking `{index, current}`. initState fires `fakeApi.getSwapAlternatives(current, locale)`. FutureBuilder renders loading / empty / list. Commit calls `PlanElementsNotifier.replaceAt(index, chosen.copyWith(swapped: true, time: current.time))`.
- [x] `ScreenStarterProposal` `Swap` button now passes `index: e.$1 - 1, current: raw[e.$1 - 1]` to `SwapSheet`.
- [x] Editor: hardcoded `"Held in his hand — perseverance"` replaced with `currentPlanProvider.draft.theme` (fallback to `l.demoSampleTheme`).
- [x] `_TimelineRow` `'· Swapped'` badge → `l.swappedBadge` (Builder context).
- [x] ARB +4 keys EN/ID (`pickAReplacement`, `swappedBadge`, `swapCurrentLabel`, `noAlternatives`); l10n regen.
- `melos run analyze` clean.

### Day 6 — Finalize + Claim-as-human dialog ✅
- [x] New `apps/pelita/lib/screens/finalize_claim_dialog.dart` — `FinalizeClaimDialog` ConsumerStateful PSheet. Eyebrow + serif title + 2 paragraphs + AI-count chip + primary `PBtn` + secondary `Back to edit`. Spinner while publishing.
- [x] `ScreenFinalize` Finalize CTA opens `PSheet.show(... FinalizeClaimDialog ...)` instead of direct `/plans/live`. On confirm: `fakeApi.finalizePlan(...)` → `publishedPlansProvider.add(...)` + `currentPlanProvider.setPublished(...)` → close → `context.go('/plans')` + `SnackBar(l.planPublishedSnack)`.
- [x] `ScreenPlansList` → `ConsumerWidget`. Renders `publishedPlansProvider` cards at top; tap → `/plans/live`. Hardcoded seed cards stay below for context.
- [x] ARB +8 keys EN/ID (`claimAuthorshipTitle`, `claimAuthorshipEyebrow`, `claimAuthorshipBody1`, `claimAuthorshipBody2`, `claimAuthorshipAiCount{count}`, `iTakeResponsibility`, `backToEdit`, `planPublishedSnack`, `publishing`). l10n regen.
- `melos run analyze` clean.

### Day 7 — Live mode bound to real plan + ID/EN content toggle ✅
- [x] `ScreenLiveMode` rewritten as `ConsumerStatefulWidget` driven by `planElementsProvider`. Per-element local timer parses `dur` ("12 min" → 12 min). `PageView` + Prev/Next/Pause/Resume buttons; swipe syncs index. Reduce-motion honored (`disableAnimations` → `jumpToPage`). Empty-state fallback if elements list is empty.
- [x] Header eyebrow now `l.live(idx+1, elements.length)`. NEXT AT card pulls next element from list. Cue text routed by element type via new `liveCueSong/Game/Sermon/Prayer` ARB keys. Element type label localized via `l.song/game/sermon/prayer.toUpperCase()`.
- [x] Contrast pass: `liveBg` (#0E1426) vs cream/white/flame/flameSoft all ≥6:1. Switched low-priority alpha-white → cream-alpha for warmer feel; high contrast preserved.
- [x] ARB +14 keys EN/ID (`livePause`, `liveResume`, `liveNext{title}`, `liveEndOfPlan`, `liveNextAt{time}`, `liveTypeDur{type,dur}`, `liveCueSong/Game/Sermon/Prayer`, `liveNoPlan`, `liveNoPlanSub`, `liveBackToPlans`). l10n regen.
- [x] Verified locale wiring: `MaterialApp.router` `locale:` watches `localeProvider`; `homeFeedProvider`/`plansListProvider` are FutureProvider.family keyed on `Locale` and re-fire on flip; seed_en.dart parity with seed_id.dart confirmed (249 lines each).
- `melos run analyze` clean across all 3 packages.

### Day 8 — Welcome carousel polish + reset devtool ✅
- [x] `ScreenOnboarding` (the actual demo opener at `/welcome`) fully i18n'd: header/Skip/Continue/GetStarted/sign-in-later + all 3 carousel pages (hint, title, sub) + page-2 run-sheet row labels + page-3 `PELITA SUGGESTS` chip, italic quote, Edit/Regenerate pill labels. All copy now bilingual EN/ID.
- [x] `ScreenPostSignup` cards rewritten with reverent tone, lifted to ARB (4 cards, eyebrow, welcome with `{name}`, title, both CTA buttons). EN/ID parity.
- [x] New `apps/pelita/lib/data/demo_reset.dart` — `resetDemoState(WidgetRef)` clears auth + currentPlan + publishedPlans + planElements + aiThinking. Includes `ThreeFingerLongPress` widget (Listener tracking active pointers; fires `onTrigger` only when 3 fingers held ≥1.2s).
- [x] Wired in `ScreenAccountHome` (now `ConsumerWidget`): profile card wrapped in `ThreeFingerLongPress` → reset + snackbar + `context.go('/welcome')` to baseline state.
- [x] ARB +28 keys EN/ID (`onboardSkip/Continue/GetStarted/SignInLater`, `onboard1Hint/Title/Sub`, `onboard2Hint/Title/Sub` + 5 row labels, `onboard3Hint/Title/Sub/Suggests/Quote/Edit/Regen`, `postSignupEyebrow/Welcome/Title` + 4 card title+sub pairs + 2 CTAs). l10n regen.
- `melos run analyze` clean across all 3 packages.

### Day 9 — Content seed pass + dry run
- [x] Sermon excerpt bumped to ~150 words (EN + ID parallel) — added disciples-in-the-boat illustration, second-person framing, "we are held" return. Reverent, plain, no hype.
- [x] Counted: 4 distinct song titles (1 starter + 3 swap alts), 3 game cards (1 starter + 3 swap alts but actually 1 starter + 3 alts gives 4 — verified), 3 swap trios per content type (song/game/sermon/prayer × 3 alts each).
- [x] `PTabBar` extended with `showPublish` bool (default `true` for backward compat); `TabShell` passes `showPublish: false`. Removes the leaking `/publish` stub from demo chrome without deleting the route. ContentType "publish" tab gone from bottom nav in mobile app.
- [ ] Dry-run end-to-end 5×. Record backup video. *(physical-phone work; runs by user)*

### Day 10 — Buffer / polish
- [x] Motion timing standardized: `ScreenOnboarding` PageView 320→250ms easeOut; carousel dot indicator 200→250ms easeOut; secondary-text AnimatedSwitcher 200→250ms easeOut. Existing 250ms motion in live mode preserved. Button press tap (100ms) and reduce-aware reorder (150ms) intentionally kept short.
- [x] Reduce-motion gate added to `_ScreenAIThinkingState._pulse`: `didChangeDependencies` reads `MediaQuery.disableAnimationsOf`, stops controller and pins to 0.5 when set, repeats otherwise. `PAIThinking` dots already honored reduce-motion before — verified.
- [ ] Phone charged, DND on, orientation locked, max brightness. *(physical prep; runs by user)*

## Critical files

| File | Change |
|------|--------|
| `apps/pelita/lib/data/fake_api.dart` | NEW — async fixture-backed API |
| `apps/pelita/lib/data/seed/seed_id.dart` | NEW — ID fixtures |
| `apps/pelita/lib/data/seed/seed_en.dart` | NEW — EN fixtures |
| `apps/pelita/lib/data/demo_reset.dart` | NEW — reset hook |
| `apps/pelita/lib/screens/finalize_claim_dialog.dart` | NEW — claim sheet |
| `packages/pelita_shared/lib/state/app_state.dart` (47+) | Add providers + `loadFromProposal` |
| `apps/pelita/lib/screens/home.dart` | Anon hydrate, sign-in gate |
| `apps/pelita/lib/screens/plans.dart` | Wire setup→thinking→proposal→editor; finalize→claim |
| `apps/pelita/lib/screens/onboarding.dart` (`ScreenPostSignup`) | i18n carousel |
| `apps/pelita/lib/screens/account.dart` | Reset gesture + locale flips content |
| `apps/pelita/lib/screens/tab_shell.dart` | Hide non-demo tabs |
| `packages/pelita_shared/lib/l10n/app_en.arb` + `app_id.arb` | ~15 new keys |

## Reuse (do not duplicate)

- `PAIThinking` (`packages/pelita_shared/lib/ui/primitives.dart`) — 0–5 step progression. Do not modify.
- `aiThinkingProvider`, `liveTimerProvider`, `authProvider` (`packages/pelita_shared/lib/state/app_state.dart`).
- `PSheet`, `PBtn`, `PTag.ai()`, `ContentCard`, `PlanCard` (`pelita_shared/ui/`).
- Existing ARB keys: `newPlan`, `themeOrSermonTopic`, `readingYourTheme`, `composingRationale`, `live`, `markAsAiAssisted`, `homeSignInPrompt`.
- `PFrameBase` `liveBg` (`packages/pelita_shared/lib/theme/tokens.dart:11`).

## Verification

On physical phone before each dry run:

1. Cold launch (kill from switcher). Welcome carousel ID.
2. Home anon loads from `homeFeedProvider`. Save tap → sign-in modal → "Continue with Google" → spinner ~600ms → authenticated.
3. Plans → "+" → theme → suggest → 5 thinking steps → starter proposal 4–6 AI-badged elements.
4. Swap one song → 3 alternatives sheet → select → element replaced.
5. Finalize → claim dialog → "Saya bertanggung jawab" → Plans tab, new card `ready`.
6. Tap new card → Go live → `ScreenLiveMode` on `liveBg`, timer ticks current plan elements.
7. Account → EN toggle → Home/Plans/detail re-render chrome + seed content in EN → toggle back.
8. Reset devtool: 3-finger long-press in Account → state baselined. Repeat 1–7 cleanly.

Tests: `melos run analyze`, `melos run format`, `melos run test`.

## Risks

- State pollution between dry runs → reset devtool. Always cold-launch on stage.
- Mirror latency → USB cable + adapter; venue check 30 min early.
- Hot-reload weirdness → test golden path in `flutter run --release` after Day 7.
- `night` on `liveBg` contrast → Day 7 phone smoke test; fall back to `cream` text for live mode if illegible.
- Off-script question → "Exists in spec, demo focuses on plan-build core."
- Backup → Day 9 recorded video walkthrough.

## Progress log

- 2026-05-17 — Plan landed. Audits complete.
- 2026-05-17 — **Day 1 ✅** Models + fake API + bilingual seeds (ID + EN) landed under `apps/pelita/lib/data/`. Analyze clean.
- 2026-05-17 — **Day 2 ✅** Models lifted to shared `state/plan_models.dart` (re-exported via barrel) to avoid dep cycle. `PlanElementsNotifier` gained `loadFromProposal` / `replaceAt` / `clear`. New providers in shared: `currentPlanProvider`, `publishedPlansProvider`. New app-side providers: `homeFeedProvider`, `plansListProvider`, `mockSignIn` helper. Workspace analyze clean.
- 2026-05-17 — **Day 3 ✅** Auth default → `signedIn: false`. Anon home hydrates from `homeFeedProvider`. Trending cards gated → `SignInSheet` (now ConsumerStateful, spinner + mockSignIn). Onboarding Skip/final CTA → `/home`. ARB +10 keys EN/ID, l10n regen. Workspace analyze clean.
- 2026-05-17 — **Day 4 ✅** Plan setup → thinking → proposal end-to-end wired through fake API. `ScreenNewPlanSetup` + `ScreenStarterProposal` → ConsumerWidget. Draft stored in `currentPlanProvider`, proposal hydrated via `loadFromProposal` mid-thinking. Header + rationale + date i18n'd. ARB +4. Workspace analyze clean.
- 2026-05-17 — **Day 5 ✅** Swap path live through fake API. `SwapSheet` ConsumerStateful, FutureBuilder, `replaceAt` with `swapped: true`. Editor theme now from draft. Swapped badge i18n'd. ARB +4. Workspace analyze clean.
- 2026-05-17 — **Day 6 ✅** Claim-as-human dialog landed (`finalize_claim_dialog.dart`). Finalize CTA → dialog → `fakeApi.finalizePlan` → `publishedPlansProvider.add` → Plans tab + snackbar. `ScreenPlansList` ConsumerWidget renders session plans. ARB +8. Workspace analyze clean. Next: Day 7 live mode bind real plan + ID/EN content toggle.
- 2026-05-17 — **Day 7 ✅** ScreenLiveMode rewritten ConsumerStateful driven by `planElementsProvider` — PageView swipe + Prev/Pause/Next/EndOfPlan buttons, per-element timer parsed from `dur`, reduce-motion honored, empty-state fallback. Cues routed by element type. ARB +14 (live*, cue*). Contrast pass on liveBg. Locale wiring verified end-to-end. Workspace analyze clean.
- 2026-05-17 — **Day 8 ✅** ScreenOnboarding (demo opener) and ScreenPostSignup fully i18n'd; carousel hints/titles/subs, run-sheet rows, suggest-card chrome and CTA labels all bilingual. `demo_reset.dart` lands `resetDemoState(WidgetRef)` + `ThreeFingerLongPress` widget; wired into Account profile card → reset + snackbar + go('/welcome'). ARB +28. Workspace analyze clean.
- 2026-05-17 — **Day 9 (partial) ✅** Sermon excerpt extended (~150 words) EN+ID; reverent illustration of disciples-in-the-boat. PTabBar got `showPublish` toggle; TabShell hides the leaking Publish stub. Song/game/sermon/prayer swap trios already in place from earlier seeds. Workspace analyze clean. Remaining for Day 9: physical-phone dry runs + backup video (manual).
- 2026-05-18 — **Day 10 (partial) ✅** Motion timings standardized to 250ms easeOut across onboarding carousel (PageController, dot indicator AnimatedContainer, secondary AnimatedSwitcher). Reduce-motion gate added to `_ScreenAIThinkingState._pulse` controller (`didChangeDependencies` stops + pins to 0.5; resumes when disabled). PAIThinking already gated. Workspace analyze clean. Remaining: physical phone prep (manual).
