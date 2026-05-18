# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository layout

Melos-managed Dart/Flutter monorepo using the pub workspace feature (`pubspec.yaml` `workspace:` field, Dart SDK `^3.11.5`).

- `apps/pelita` — Flutter mobile app (iOS/Android). Primary product surface.
- `apps/pelita_web` — Flutter web app (Chrome target).
- `packages/pelita_shared` — Shared Flutter package. Both apps depend on it via `path: ../../packages/pelita_shared`. Put cross-app code (models, widgets, theming, bilingual strings, etc.) here, not duplicated in apps.
- `docs/pelita-comprehensive-spec.md` — Canonical product/UX spec. Source of truth for vision, roles, content model, flows, screens, components. Read before designing features.

`apps/pelita` has design system + Riverpod state + go_router scaffolding. `apps/pelita_web` is still a bare scaffold. `packages/pelita_shared` is being populated via the migration below.

## pelita_shared

Shared design system and state live in `packages/pelita_shared/lib/`:
- `theme/` — `tokens.dart` (PColors, PRadii, PShadows), `typography.dart` (PType), `pelita_theme.dart` (`pelitaTheme()` Material3).
- `ui/` — `icons.dart` (PIcon, PelitaMark), `primitives.dart` (PFrameBase, PNav, PTabBar, PBtn, PTag, PChip, PAvatar, PAIPanel, PAIThinking, PSection, PEyebrow, PRow, POrnament, `pcardDecoration`), `cards.dart` (ContentCard, PlanCard, ContentType, PlanStatus).
- `state/app_state.dart` — Riverpod providers (auth, AI thinking, plan elements, live timer, accent).
- `l10n/` — `gen_l10n` setup with `app_en.arb` + `app_id.arb`; exports `AppLocalizations`.
- Barrel: `import 'package:pelita_shared/pelita_shared.dart';` re-exports everything above.

Mobile-only code in `apps/pelita/lib/`:
- `main.dart` — wires `AppLocalizations.localizationsDelegates` + `supportedLocales` on `MaterialApp.router`.
- `router.dart` — go_router config.
- `screens/` — all screens use mobile chrome (`PTabBar`, `BottomNavigationBar` via `TabShell`).
- `ui/primitives.dart` — thin `PFrame` wrapping `PFrameBase` with `SafeArea(bottom: false)`; also re-exports the shared barrel so screens keep `import '../ui/primitives.dart';`.

When adding strings or screens, add keys to both ARB files; bilingual EN/ID is required. `apps/pelita_web` already depends on `pelita_shared` but does not yet consume it — wiring web's `main.dart` to use `pelitaTheme()` is a later task.

## Common commands

All workflows go through Melos at the repo root.

- Bootstrap after clone or dependency changes: `melos bootstrap` (runs `dart pub get` per package).
- Analyze entire workspace: `melos run analyze`.
- Check formatting: `melos run format`. Apply: `melos run format:fix`.
- Test all packages with tests: `melos run test` (runs `flutter test` where a `test/` dir exists).
- Run mobile app: `melos run run:pelita`.
- Run web app in Chrome: `melos run run:pelita_web`.
- Clean: `melos run clean`.

Single-package work (run inside the package dir):
- One test file: `flutter test test/path/to/foo_test.dart`.
- One test by name: `flutter test --plain-name "<test name>"`.
- Analyze one package: `dart analyze .`.

## Product constraints from the spec

When implementing features, these spec-level rules drive design decisions:

- **Bilingual (English + Bahasa Indonesia) is core**, not an afterthought. User-facing strings must be localizable from day one — put them in `pelita_shared`.
- **Mobile-first, mobile-only product.** `pelita_web` exists but the mobile app is the primary surface; do not retrofit mobile from desktop layouts.
- **Three soft roles**: anonymous (device-ID only), authenticated, contributor. Anonymous users can browse/search/read but cannot favorite, follow, report, or create. Gate writes accordingly.
- **No paywalls, no premium tiers, no ads.** Donation-supported. Avoid introducing concepts that imply tiering.
- **AI-assisted content must be flagged.** Any AI generation surface needs a "claimed by human" step before publish.
- **Default-silent notifications** (opt-in only).

## Design Context

Visual/UX spec lives in `docs/pelita-comprehensive-spec.md` §21–22. This section is the distilled north star — read it before any design or UI work.

### Users
Christian leaders (pastors, worship/youth/kids ministry leads) planning weekly services. Mobile in hand, often on the move, often bilingual EN/ID — Indonesia-leaning but denomination-neutral (mainline Protestant, charismatic, non-denominational). Three soft roles emerge from behavior, not settings: anonymous → authenticated → contributor. Job to be done: assemble a coherent service (theme + sermon + games + songs) in minutes, trusting the source.

### Brand Personality
Reverent, quiet, well-made. Name "Pelita" = Indonesian for *oil lamp* (Psalm 119:105). Target feel: **candlelight in a quiet room** — warm, unhurried, crafted. Three words: **reverent, warm, restrained**. Voice in copy: plain, calm, second-person, never hype, never corporate, never "magical AI" framing.

### Aesthetic Direction
- **Light theme only in v1.** Tokens `night`/`liveBg` exist but reserved for Live/projection surfaces and AI-thinking moments. No full dark mode yet.
- **Palette:** cream surface (`#FBF7F0`), flame primary (`#E8A53D`), night secondary (`#1A2238`). Sage success, ochre warning, brick destructive. Religious symbolism stays out of chrome — meaning lives in the content.
- **Typography:** humanist serif for headings (Crimson Pro), clean mono/sans for body and labels (DM Mono, IBM Plex Mono). Avoid extreme weights. Eyebrow micro caps for section labels.
- **Motion:** 250ms ease-out in / ease-in out. Purposeful, not decorative. AI thinking = 1.2s pulse. Always honor `reduce motion`.
- **Reference moodboard:** Lectio 365 / Pray As You Go (devotional calm, serif-led, restrained) + Things 3 / Bear / iA Writer (craft-feel, typography-first, minimal chrome).
- **Anti-references — must NOT feel like:**
  - YouVersion / megachurch apps (busy feeds, heavy religious imagery, denominational chrome).
  - Gamified / streaks / hype (no badges, no dopamine loops, no Duolingo nudging).
  - AI-first / ChatGPT-wrapper aesthetic (no big chat boxes, no robot avatars, no neon gradients, no "magic" framing).

### Design Principles
1. **Reverent over flashy.** When in doubt, take the quieter choice. Whitespace, restraint, and typographic care beat color, ornament, and motion.
2. **Bilingual-first.** Every label, error, and microcopy ships in EN + ID from day one via `pelita_shared/l10n`. Never hard-code user-facing strings.
3. **AI is assistant, not author.** AI surfaces are always flagged, always require a human "claim" before publish, never imitate authorship.
4. **Denomination-neutral chrome.** No crosses, doves, or tradition-specific iconography in UI. Sacred meaning belongs in user content, not chrome.
5. **Respect attention.** Default-silent notifications, no gamification, no streaks, no urgency theater. The app should feel like a tool that gets out of the way.
6. **Mobile-only mental model.** Design for one-handed phone use in a sanctuary, not a desktop retrofit. 44pt min touch targets, 8pt min spacing.
