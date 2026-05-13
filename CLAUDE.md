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
