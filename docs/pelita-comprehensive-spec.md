# Pelita — Comprehensive System Design & UX Specification

*Canonical reference document. Covers the entire app end-to-end: vision, structure, content model, flows, screens, components, systems, edge cases, and launch readiness.*

*Companion to but supersedes earlier brainstorming and screen design docs.*

---

# Table of Contents

1. [Document Purpose & Scope](#1-document-purpose--scope)
2. [Product Vision & Principles](#2-product-vision--principles)
3. [User Roles, Permissions & Account Types](#3-user-roles-permissions--account-types)
4. [Information Architecture](#4-information-architecture)
5. [Content Model (Conceptual)](#5-content-model-conceptual)
6. [Tag Taxonomy System](#6-tag-taxonomy-system)
7. [Bilingual System](#7-bilingual-system)
8. [End-to-End User Flows](#8-end-to-end-user-flows)
9. [Screen Inventory](#9-screen-inventory)
10. [UI Component Library](#10-ui-component-library)
11. [Interaction Patterns](#11-interaction-patterns)
12. [AI Integration Points](#12-ai-integration-points)
13. [Trust, Safety & Moderation System](#13-trust-safety--moderation-system)
14. [Notification System](#14-notification-system)
15. [Contribute System](#15-contribute-system)
16. [Onboarding System](#16-onboarding-system)
17. [Search System](#17-search-system)
18. [Personalization System](#18-personalization-system)
19. [Authentication & Account Management](#19-authentication--account-management)
20. [Admin Tooling (Internal)](#20-admin-tooling-internal)
21. [Visual Design System](#21-visual-design-system)
22. [Accessibility](#22-accessibility)
23. [Privacy & Data](#23-privacy--data)
24. [Edge Cases & Failure Modes](#24-edge-cases--failure-modes)
25. [Launch Readiness Checklist](#25-launch-readiness-checklist)
26. [Open Questions & Future Considerations](#26-open-questions--future-considerations)

---

# 1. Document Purpose & Scope

This specification defines the Pelita mobile app in full, at the product and UX level. It covers what the app does, who it serves, how every feature works, how every screen behaves, and how the systems fit together.

**In scope:** vision, user roles, navigation, content model, every user flow, screen-by-screen specs, component library, interaction patterns, trust & safety, contribute system, notifications, onboarding, search, personalization, authentication, admin tooling, accessibility, privacy, edge cases.

**Out of scope:** code, frameworks, database schemas, API specifications, infrastructure, deployment, specific third-party tooling choices. These are implementation decisions for the solo developer to make from this spec.

---

# 2. Product Vision & Principles

## 2.1 Vision
A mobile app where any Christian leader can plan a service in minutes by setting a theme and letting Pelita suggest sermons, games, and songs that all reinforce it — drawing from a community-built library of human-authored and AI-assisted content. Free to browse, free to use, supported by transparent donations. Bilingual (English + Bahasa Indonesia). Reverent in tone. Built for mainline Protestant, charismatic, and non-denominational contexts.

## 2.2 Principles
- **Reverent, not corporate.** Voice and visuals feel like a quiet, well-made tool — not a flashy app.
- **Free without compromise.** No paywalls, no premium tiers, no ads. Ever.
- **Transparency builds trust.** Every dollar is accounted for; every AI-assisted piece is flagged; every operating cost is visible.
- **Mobile-first, mobile-only.** Designed for phones, not retrofitted from desktop.
- **AI as assistant, not author.** AI drafts; humans claim, edit, and take responsibility.
- **Community over hierarchy.** No "verified leader" tiers in v1. Depth of contribution defines status.
- **Default-silent.** Notifications are opt-in. The app respects users' attention.
- **Denomination-neutral chrome.** Religious meaning lives in the content; UI stays accessible across traditions.

---

# 3. User Roles, Permissions & Account Types

## 3.1 Roles

Pelita has three roles. Roles are soft — they emerge from user behavior, not from settings.

### Anonymous user
- Has not logged in.
- Identified by **device ID** for personalization (language preference, recently viewed).
- Can: browse, search, read all public content, view author profiles, switch language, access onboarding cards.
- Cannot: favorite, follow, upvote, report, create content, build service plans, join teams, comment, contribute (no login = no payment record).

### Authenticated user
- Has signed in.
- Has all anonymous capabilities **plus**: favorite, follow, upvote, report, create content, build service plans, join teams, comment, contribute, edit own profile, manage notifications.
- Becomes an **author** the moment they publish content; becomes a **leader** the moment they build a service plan. No formal upgrade required.

### Admin (internal only)
- The operator of the app (you, initially).
- Has all authenticated capabilities **plus**: review moderation queue, manage featured content, create/edit operations, generate transparency reports, review override-published content, edit any author profile in moderation situations, ban/restore accounts.
- Admin tools live in a separate admin surface (see §20), not in the consumer app.

## 3.2 Permission Matrix

| Action | Anon | Auth | Admin |
|---|:-:|:-:|:-:|
| Browse public content | ✅ | ✅ | ✅ |
| Search | ✅ | ✅ | ✅ |
| Read content detail | ✅ | ✅ | ✅ |
| View author profile | ✅ | ✅ | ✅ |
| Save language preference (device) | ✅ | ✅ | ✅ |
| Favorite content | ❌ | ✅ | ✅ |
| Follow author | ❌ | ✅ | ✅ |
| Upvote content | ❌ | ✅ | ✅ |
| Report content | ❌ | ✅ | ✅ |
| Create draft content | ❌ | ✅ | ✅ |
| Publish content to public | ❌ | ✅ | ✅ |
| Build service plan | ❌ | ✅ | ✅ |
| Share plan via invite link | ❌ | ✅ | ✅ |
| Join team via link | ❌ | ✅ | ✅ |
| Comment on team plan | ❌ | ✅ | ✅ |
| Contribute (donate) | ❌ | ✅ | ✅ |
| Edit own content/profile | ❌ | ✅ | ✅ |
| Review moderation queue | ❌ | ❌ | ✅ |
| Curate featured content | ❌ | ❌ | ✅ |
| Manage operations | ❌ | ❌ | ✅ |

## 3.3 Account states
- **Active** — normal use.
- **Suspended** — admin action; can read but cannot create, publish, comment, or upvote. Sees a banner explaining why.
- **Deleted** — user-requested. Content anonymized (author shown as "Deleted user"), favorites/follows removed, profile gone. Email retained only for legal/audit if required.
- **Banned** — admin action for severe TOS violation. Account inaccessible.

---

# 4. Information Architecture

## 4.1 Top-level navigation

Bottom tab bar, 4 tabs:

| Tab | Icon | Screen |
|---|---|---|
| Home | 🏠 | Discovery surface — featured, trending, browse |
| Plans | 📋 | Service Builder hub — my plans, shared plans, create new |
| Publish | ✍️ | Publisher hub — my content drafts, published, shared |
| Account | 👤 | Profile, settings, contribute, sign in/out |

For anonymous users, Plans / Publish / Account tabs still appear but tapping them prompts sign-in. Home is fully usable without login.

## 4.2 Screen hierarchy

```
ROOT
├── Onboarding (first launch only)
│   ├── Welcome card 1
│   ├── Welcome card 2
│   └── Welcome card 3
│
├── Home (tab)
│   ├── Search
│   │   └── Search results
│   ├── Content detail (sermon / game / song)
│   │   ├── Author profile
│   │   ├── Report content (modal)
│   │   └── Add to plan (sheet)
│   ├── Category browse (sermons / songs / games)
│   └── Featured content (curated)
│
├── Plans (tab)
│   ├── Plans list (upcoming, shared, past)
│   ├── New service plan
│   │   ├── Plan setup
│   │   ├── Starter plan proposal
│   │   └── Plan editor
│   │       ├── Element editor
│   │       ├── Share dialog
│   │       └── Finalize confirmation
│   └── Past plans archive
│
├── Publish (tab)
│   ├── My content (drafts, published, shared)
│   ├── New content type picker
│   ├── Sermon editor (3 entry modes)
│   │   ├── AI draft setup
│   │   ├── Outline editor
│   │   └── Preview & publish
│   ├── Game editor
│   └── Song entry form
│
├── Account (tab)
│   ├── Profile (edit)
│   ├── Settings
│   │   ├── Language preferences
│   │   ├── Notifications
│   │   ├── Privacy & data
│   │   └── About
│   ├── Contribute
│   │   ├── Operations list
│   │   ├── Contribution flow
│   │   ├── My contributions
│   │   └── Transparency reports
│   ├── My favorites
│   ├── Following / Followers
│   └── Notification center
│
└── Auth (modal, can appear from any tab)
    ├── Sign in with email (magic link)
    ├── Sign in with Google
    └── Sign in with Apple (iOS)
```

## 4.3 Modal vs. push navigation patterns

- **Push (slide in from right)**: drilling deeper into the same context (content detail from list, element editor from plan, search results from search).
- **Modal (slide up from bottom)**: tasks that interrupt the current flow (sign-in prompt, share dialog, report content, add to plan).
- **Bottom sheet**: contextual choices that don't require full screen (filter options, sort options, language picker).
- **Full-screen takeover**: only for onboarding, payment flow, and critical confirmations.

---

# 5. Content Model (Conceptual)

Each content type has its own structure plus shared metadata. This section defines the conceptual model — fields and meanings, not technical storage.

## 5.1 Universal fields (all content)

| Field | Description |
|---|---|
| ID | Unique identifier |
| Type | sermon / game / song |
| Title | Display title |
| Author | Reference to user profile |
| AI-assisted | Boolean — was AI used in creation |
| Created date | Timestamp |
| Updated date | Timestamp |
| Visibility | private / team / public |
| Language | EN / ID / both |
| Theme tags | Array of tag references |
| Audience target | kids / teens / young adults / adults / mixed |
| Upvote count | Integer, public |
| Report count | Integer, admin-visible only |
| Featured | Boolean — admin curation flag |

## 5.2 Sermon-specific fields

| Field | Description |
|---|---|
| Outline sections | Ordered list of {title, content, voice notes flag} |
| Length (minutes) | 5 / 10 / 15 / 20 / 30+ |
| Tone | devotional / expository / evangelistic / testimonial |
| Scripture references | Free-text list (e.g., "Romans 8:28–30") |
| Notes for delivery | Optional speaker notes |

## 5.3 Game-specific fields

| Field | Description |
|---|---|
| Instructions | Step-by-step text |
| Group size | small (<10) / medium (10–30) / large (30+) / any |
| Time required | 5 / 10 / 15 / 20+ min |
| Energy level | calm / medium / high |
| Materials | List of required items (none / paper / props / etc.) |
| Location | indoor / outdoor / either |
| Variations | Optional alternate versions |

## 5.4 Song-specific fields

| Field | Description |
|---|---|
| Artist/Composer | String |
| Mood | reflective / upbeat / anthemic / intimate |
| Key | Optional (e.g., G major) |
| Position-in-service | opener / worship / response / closer / any |
| Medley pairings | References to other songs that pair well |
| External links | YouTube URL, Spotify URL — optional, not hosted |
| Note: No lyrics in v1 | (deferred to phase 4 due to licensing) |

## 5.5 Service Plan fields

| Field | Description |
|---|---|
| ID | Unique identifier |
| Name | User-supplied (e.g., "Sunday Service — May 17") |
| Date | Target service date |
| Theme | String |
| Audience | Same options as content |
| Language | EN / ID / both |
| Target length | Minutes |
| Total length | Auto-calculated from elements |
| Status | draft / shared / finalized / archived |
| Elements | Ordered list (see 5.6) |
| Author | Reference to user |
| Team | Optional team reference |
| Created/Updated | Timestamps |

## 5.6 Service Plan Element fields

| Field | Description |
|---|---|
| Position | Ordinal in plan |
| Type | opening prayer / song / scripture reading / sermon / communion / offering / icebreaker / announcement / response time / closing prayer / custom |
| Linked content | Optional reference to a sermon/game/song |
| Custom content | If no linked content: inline title + notes |
| Estimated duration | Minutes |
| Responsible party | Optional reference to user / team member |
| Team notes | Plain text notes for the team |

## 5.7 User / Author profile

| Field | Description |
|---|---|
| ID | Unique identifier |
| Display name | User-supplied |
| Email | For auth and notifications |
| Profile photo | Optional |
| Bio | Optional short description |
| Church / Affiliation | Optional |
| Preferred language(s) | EN / ID / both |
| Total upvotes received | Aggregate across content |
| Total content count | By type |
| Follower count | Public |
| Following count | Public |
| Joined date | Public |
| Account state | active / suspended / deleted / banned |

## 5.8 Team

| Field | Description |
|---|---|
| ID | Unique identifier |
| Name | User-supplied |
| Invite link | Tokenized URL |
| Created by | Reference to user |
| Members | List of user references |
| Created date | Timestamp |

In v1, teams are flat (no roles). Phase 3 introduces admin / member roles.

## 5.9 Comment (on service plan elements)

| Field | Description |
|---|---|
| ID | Unique identifier |
| Element ref | The plan element commented on |
| Author | User reference |
| Body | Text |
| Created / Edited timestamps | |

In v1, comments are flat (no threading), editable by author, deletable by author or admin.

## 5.10 Tag

| Field | Description |
|---|---|
| ID | Stable identifier |
| EN label | English display |
| ID label | Indonesian display |
| Category | theme / audience / mood / season |
| Description | Optional explainer for admin |

See §6 for the taxonomy itself.

## 5.11 Notification

| Field | Description |
|---|---|
| ID | Unique identifier |
| Recipient | User reference |
| Category | team / service / milestone / followed / moderation / app |
| Trigger | Specific event (e.g., "comment on your plan") |
| Subject / Body | Display copy |
| Deep link | Target screen |
| Created / Read timestamps | |

## 5.12 Report (moderation)

| Field | Description |
|---|---|
| ID | Unique identifier |
| Reporter | User reference |
| Reported content | Content reference |
| Reason | heretical / inappropriate / copyright / spam / other |
| Note | Optional free text |
| Status | pending / reviewed / actioned / dismissed |
| Admin notes | Internal |
| Created / Resolved timestamps | |

## 5.13 Operation (contribute)

| Field | Description |
|---|---|
| ID | Unique identifier |
| Title (EN + ID) | Localized |
| Description (EN + ID) | Localized |
| Icon | Emoji or asset reference |
| Goal amount | Currency, integer cents |
| Raised amount | Currency, integer cents |
| Period | one-time / monthly / annual |
| Deadline | Optional |
| Status | upcoming / active / funded / archived |
| Created date | |

## 5.14 Contribution (donation record)

| Field | Description |
|---|---|
| ID | Unique identifier |
| User | Reference to user |
| Operation | Reference to operation |
| Amount | Currency |
| Frequency | one-time / recurring |
| Status | pending / succeeded / failed / refunded |
| Receipt link | External payment processor URL |
| Created date | |

---

# 6. Tag Taxonomy System

## 6.1 Principles
- Tags are **curated** by admin in v1. Users cannot create new tags; they select from a controlled vocabulary.
- Each tag is **bilingual** — has both EN and ID labels mapped to a single concept.
- Tags are organized into **categories**: theme, audience, mood, season.
- Tag suggestions for new content come from AI analysis + author choice, but final selection is from the controlled list.

## 6.2 Initial taxonomy (seed at launch)

**Theme tags** (~25 launch tags):
forgiveness / pengampunan • faith / iman • hope / pengharapan • love / kasih • grace / anugerah • perseverance / ketekunan • identity / identitas • prayer / doa • suffering / penderitaan • joy / sukacita • obedience / ketaatan • repentance / pertobatan • salvation / keselamatan • community / persekutuan • service / pelayanan • discipleship / pemuridan • holiness / kekudusan • mercy / belas kasihan • trust / percaya • thanksgiving / pengucapan syukur • surrender / penyerahan • worship / penyembahan • mission / misi • family / keluarga • leadership / kepemimpinan

**Audience tags**:
kids / anak • teens / remaja • young adults / pemuda • adults / dewasa • mixed / campuran

**Mood tags** (mainly for songs):
reflective / reflektif • upbeat / semangat • anthemic / megah • intimate / intim • celebratory / sukacita

**Season tags** (optional, used sparingly):
Advent • Christmas / Natal • Lent / Pra-Paskah • Easter / Paskah • Pentecost / Pentakosta • Ordinary / Umum

## 6.3 Tag suggestion (AI-assisted)
When a user creates content, AI analyzes the body and suggests 2–4 relevant tags from the controlled list. User confirms or adjusts.

## 6.4 Tag governance
- Admin can add/edit/retire tags via admin tooling (§20).
- Adding a tag requires both EN and ID labels.
- Retiring a tag reassigns existing content to a successor tag.

---

# 7. Bilingual System

## 7.1 Two layers of bilingualism

**Layer 1: UI strings** — every label, button, error message, onboarding card has EN and ID versions. UI follows the user's selected app language.

**Layer 2: Content language** — content (sermons, games, songs) has its own language tag, independent of UI. A user can use the app in English while filtering content to Indonesian only, or both.

## 7.2 Language preference

Stored at three levels:
- **Device-ID level** (anonymous): UI language + content language(s)
- **Account level** (logged in): same preferences, migrated from device on first login
- **Session level**: temporary override via language toggle (🌐) on home screen

Toggle priority on home: session > account > device > default. Default for ID locale = Indonesian UI + Indonesian content; default for other locales = English UI + Both content.

## 7.3 Mixed-language content

Sermons in English with Bahasa scripture references, songs sung in both languages, etc. — these are tagged as `Both`. They surface in either language filter.

## 7.4 Translation features

- **Phase 1**: none. Content stays in its authored language.
- **Phase 2**: "Translate this" action on content detail. AI translates body to user's preferred language; original always accessible. Translation is per-view, not stored (until users mark it as "verified accurate" — phase 3).

## 7.5 Tag bilingualism in search

Searching "forgiveness" matches content tagged with the bilingual `forgiveness/pengampunan` tag regardless of UI language. Searching "pengampunan" matches the same.

## 7.6 Notifications and emails

Delivered in the user's account language preference.

---

# 8. End-to-End User Flows

This is the largest section. Each flow is documented with: actor, trigger, preconditions, step-by-step, postconditions, alternates, error cases.

## F1 — Anonymous browse → discover content

**Actor**: Anonymous user (first-time, or returning without login)
**Trigger**: Opens the app
**Preconditions**: App installed; device language detected; if first launch, hasn't completed onboarding

**Steps:**
1. App launches. If first launch, show onboarding (F2). Otherwise skip to step 2.
2. Home screen loads with featured content, trending content, category links.
3. User scrolls, taps a featured sermon card.
4. Content detail screen opens with title, author, theme tags, body, upvote count, related content suggestions.
5. User reads.
6. User taps another related content card → detail.
7. User taps back arrow → returns to previous screen.

**Postconditions**: User has explored content. Device ID stores recent views and inferred preference for further suggestions. No account created.

**Alternates**:
- User taps search bar from home → search screen (F5).
- User taps "Add to plan" or "Favorite" on detail → prompted to sign in (F2).
- User taps author name → author profile.

**Error cases**:
- No network: cached recents displayed; "Updating..." indicator at top.
- Content not found: friendly error with "Back to Home" button.

## F2 — First-time onboarding + sign-up

**Actor**: First-time user
**Trigger**: First app open
**Preconditions**: App freshly installed

**Steps:**
1. **Welcome card 1**: "Browse sermons, games, and songs from churches around the world." Image of a glowing lamp. [Skip] [Next]
2. **Welcome card 2**: "Plan complete services in minutes — let AI suggest content by theme." Image of a service plan. [Skip] [Next]
3. **Welcome card 3**: "Free to use. Free to share. Supported by the community." [Skip] [Get started]
4. User taps "Get started" → home screen (anonymous).
5. Later in the session, user attempts a gated action (favorite, plan, etc.) → sign-in modal appears.
6. **Sign-in modal**: three options — Continue with Google, Continue with Apple (iOS only), Continue with Email.
7. If email: enters email → "Check your email for a sign-in link" → opens email → taps magic link → returns to app, signed in.
8. Post-signup mini-tour (4 cards) → first action.

**Postconditions**: User has an account, signed in, device prefs migrated.

**Alternates**:
- User skips welcome cards entirely.
- User declines sign-in modal → stays anonymous.

**Error cases**:
- Magic link expired (>15 min): "Request a new link" UI.
- Email already exists with different sign-in method: friendly notice "It looks like you signed up with Google before — try that instead."

## F3 — Leader plans a service (the killer flow)

**Actor**: Authenticated user (leader)
**Trigger**: Taps "+" in Plans tab, or taps "Plan a service" CTA elsewhere
**Preconditions**: Signed in

**Steps:**
1. Plans tab → tap "+" → **New Service Plan setup screen**.
2. Fills in: service name (optional), date, theme (autocomplete from tag taxonomy), audience (radio), language (radio), target length (picker).
3. Taps **Suggest a starter plan**. (Or "Start from blank" — see alternate.)
4. Loading state with AI thinking indicator.
5. **Starter plan proposal screen** appears with 4–6 suggested elements: icebreaker, songs, sermon outline, response song, closing. Each shows: title, type, estimated duration, "why this was picked" line, [Swap] [Remove] [Use] buttons.
6. User taps **Swap** on the icebreaker → swap sheet appears with 3–5 alternative games from library matching theme/audience → picks one.
7. User taps **Use this plan** at the bottom → plan is created and saved as draft.
8. **Plan Editor** opens showing the saved plan.
9. User taps the sermon element → element detail expands.
10. User taps "Edit outline in Publisher" (since they want to customize) → jumps to Publisher in sermon edit mode.
11. User edits a section using voice input → autosaves.
12. User taps back → returns to plan editor.
13. User taps **Share** → share dialog → toggles visibility to "My team" → copies invite link → sends via WhatsApp.
14. Sunday morning: user opens plan, taps **Finalize** → confirmation modal "Lock this plan for May 22? You can still edit if needed." → confirms.
15. User runs the service with the app open, swiping through elements as they go.
16. After Sunday: plan auto-archives 24 hours after its date (configurable). Appears in "Past services."

**Postconditions**: Service plan exists in user's plans list. Team can view. Past services archive grows.

**Alternates**:
- **Start from blank**: skip starter proposal; plan editor opens with empty plan; user manually adds elements via "+ Add element."
- **Regenerate**: from starter proposal, user taps "Regenerate" if nothing fits → new proposal.
- **Share publicly**: visibility set to "Anyone with the link" — useful for shared events.

**Error cases**:
- AI generation fails: fallback to manual plan; toast "Couldn't generate suggestions — start from blank instead."
- Library empty for a theme: starter proposal explains it and offers AI-drafted sermon as fallback for sermon slot.
- Conflicting edits (rare in v1, since team members view-only on shared plans).

## F4 — Author creates a sermon with AI assist

**Actor**: Authenticated user
**Trigger**: Publish tab → "+" → Sermon, or from Service Builder element link
**Preconditions**: Signed in

**Steps:**
1. Publish tab → "+" → choose "Sermon" → **How do you want to start?** screen with three options.
2. Taps **Use AI to draft** → AI draft setup screen.
3. Fills in: topic, audience, tone, length, scripture references (free text), language.
4. Taps **Generate outline** → loading state.
5. **Outline Editor** opens with AI-generated structure: title (editable), 3–5 sections, AI-assisted badge auto-attached.
6. User edits a section's content using touch or voice input.
7. Autosave every 30 seconds and on blur. "Saved" indicator at top.
8. User taps **Preview** → preview screen with full sermon read-view.
9. Selects visibility: keep as draft / share with team / publish to public library.
10. Taps **Publish**.
11. **AI Pre-Screen modal** runs in background:
    - Pass: content publishes immediately. Toast "Published." Sermon appears in My Content → Published.
    - Flag: modal shows specific concerns ("Section 2 references 'Hebrews 5:18' — this verse doesn't appear to exist"). User can [Edit draft] or [Publish anyway].
12. If published anyway, content is published with internal "review needed" flag for admin queue.

**Postconditions**: Sermon exists in library; appears in Publish tab; visible to its audience.

**Alternates**:
- **Adapt from library**: instead of AI, choose an existing sermon as starting point — its content copies into editor, original author credited as "Adapted from."
- **Write from scratch**: blank outline editor; user adds sections manually.

**Error cases**:
- AI fails to generate: "Couldn't generate. Try again or write from scratch." retry button + manual option.
- Voice input fails: fallback to keyboard; quiet error message.
- Network drops mid-edit: drafts cached locally; sync when network returns.

## F5 — Author creates a game

**Actor**: Authenticated user
**Trigger**: Publish tab → "+" → Game
**Preconditions**: Signed in

**Steps:**
1. **Game Editor form** opens with fields:
   - Title
   - Theme tags (select from list, 1–3 tags)
   - Audience (radio)
   - Group size (small / medium / large / any)
   - Time required (picker)
   - Energy level (calm / medium / high)
   - Materials (multi-select: none, paper, props, screen, other)
   - Location (indoor / outdoor / either)
   - Instructions (multi-line text)
   - Optional variations (text)
   - Language (radio)
2. AI assist available: tap **✨ Help me describe this game** → AI prompts user briefly ("Briefly describe the game in 1–2 sentences"), then expands into structured instructions.
3. Save draft / Preview / Publish (same flow as sermon).

**Postconditions**: Game exists in library.

**Alternates / Error**: similar to F4.

## F6 — Author adds a song

**Actor**: Authenticated user
**Trigger**: Publish tab → "+" → Song
**Preconditions**: Signed in

**Steps:**
1. **Song Entry form** opens:
   - Title
   - Artist / Composer
   - Language (radio)
   - Theme tags (1–3)
   - Mood (radio)
   - Key (optional text)
   - Position-in-service (multi-select)
   - Suggested medleys (search and link other songs)
   - External link (optional YouTube/Spotify URL)
2. Save / Publish (no AI for songs in v1; AI may suggest theme tags based on title in phase 2).

**Postconditions**: Song appears in library.

**Note**: No lyrics field. v4 may add this pending licensing.

## F7 — Team collaboration on a service plan

**Actor**: Plan author + team members
**Trigger**: Author shares plan with team
**Preconditions**: Plan exists; author signed in

**Steps:**
1. Author opens plan → **Share** → sets visibility "My team" → invite link copied.
2. Author sends link to team via external channel (WhatsApp, etc.).
3. Team member taps link:
   - If app not installed: app store deep link.
   - If installed but not signed in: opens app, shows read-only plan preview with sign-in CTA.
   - If signed in: opens app, prompts to join team.
4. Team member taps **Join team** → joined.
5. Now sees plan in their Plans → Shared with me. Can:
   - View all elements.
   - Add per-element comments.
   - Cannot edit the plan structure.
6. Author receives notification "Ruth joined your team."
7. Team member adds comment on a sermon element → author receives notification.
8. Author replies, edits plan in response → team sees updates live.
9. Author finalizes plan; comments remain visible.
10. Post-service: plan archived; comments archived with it.

**Postconditions**: Plan has team comments; team membership persists for future plans.

**Alternates**:
- Team member leaves team → Account → Teams → Leave team (confirmation modal).
- Author removes team member → admin-only in v1 (use case rare).

**Error cases**:
- Invite link expired/revoked: friendly error "This invite is no longer active."
- Team member tries to edit elements → action unavailable (read-only).

## F8 — Discovery via search

**Actor**: Anyone
**Trigger**: Taps search bar on home, or filters from category browse
**Preconditions**: None

**Steps:**
1. Tap search bar → **Search screen** opens, keyboard auto-focuses.
2. Recent searches (if any) shown below input.
3. User types "perseverance" → live suggestions appear: matching tag, content titles, author names.
4. User taps the **perseverance** tag → results filtered by that tag.
5. Results screen shows: filter chips (content type, audience, language, length), sort menu (relevance / most upvoted / newest), result list with content cards.
6. User taps **Filter** → bottom sheet with all filter options.
7. Applies filters → results update.
8. Taps a result → content detail.

**Postconditions**: User found content. Recent search saved (device or account).

## F9 — Engagement: favorite, upvote, follow

**Actor**: Authenticated user
**Trigger**: Various
**Preconditions**: Signed in

**Steps (favorite a sermon):**
1. On sermon detail, tap heart icon → filled state, "Saved to favorites" toast.
2. Goes to Account → My Favorites → sees the sermon.

**Steps (upvote a sermon):**
1. On sermon detail, tap upvote (👍) button → filled state, count increments.
2. Upvote contributes to author's total and content's ranking.
3. Tapping again removes upvote.

**Steps (follow an author):**
1. Tap author name → author profile.
2. Tap **Follow** → followed; button changes to **Following**.
3. Author profile appears in user's Following list.
4. Author's new content surfaces in home "From people you follow."
5. Author optionally receives "X followed you" notification (off by default).

**Postconditions**: Engagement recorded; profiles/feeds update.

## F10 — Report content

**Actor**: Authenticated user
**Trigger**: On content detail, tap "⋯" → Report
**Preconditions**: Signed in

**Steps:**
1. **Report modal** opens with reason categories: heretical, inappropriate, copyright concern, spam, other.
2. User picks one + optional note.
3. Submit → "Thanks for letting us know — our team will review."
4. Report enters admin queue.
5. User receives notification when resolved (off by default for "no action" outcomes; on for "action taken" outcomes).

**Postconditions**: Report logged for admin review.

**Alternates**:
- Spam reports: lightweight; if a user reports >3 times in a session, throttled.
- Duplicate report on same content from same user: prevented; UI says "You've already reported this."

## F11 — Admin reviews moderation queue (internal flow)

**Actor**: Admin
**Trigger**: Admin signs into admin surface
**Preconditions**: Has admin credentials

**Steps:**
1. Admin opens moderation queue.
2. Sees list of pending reports + override-published items, sorted by priority (multiple reports, severity).
3. Taps an item → review screen with: content body, reporter notes, similar past reports on this author, action buttons.
4. Actions: **Dismiss** (no issue), **Warn author** (private notification), **Unpublish** (content removed from public), **Suspend account**, **Ban account**.
5. Action logged with admin notes.
6. Notification sent to relevant parties (author if action taken; reporter if requested).

**Postconditions**: Moderation queue decreases; content state updates.

## F12 — User contributes (donation)

**Actor**: Authenticated user
**Trigger**: Account tab → Contribute, or annual prompt, or operation card tap from a transparency post
**Preconditions**: Signed in

**Steps:**
1. **Contribute screen** opens — framing copy + active operations.
2. User taps an operation card → **Contribution flow** screen.
3. Picks amount (preset chips or custom) and frequency (one-time / monthly).
4. Sees summary: amount, fees, what reaches Pelita.
5. Taps **Continue to payment** → external payment processor (in-app webview or native sheet).
6. Completes payment via payment processor.
7. Returns to app → success screen with thanks + impact: "Your $25 covers about 4 days of server costs."
8. Receipt emailed.
9. Contribution recorded; operation progress bar updates.
10. If recurring: user can manage/cancel in Account → My Contributions.

**Postconditions**: Contribution succeeded; operation closer to goal.

**Alternates**:
- **Give where most needed**: amount distributed across operations by largest gap.
- **Failed payment**: friendly error; suggests retry or different method.

## F13 — User views transparency report

**Actor**: Anyone (anonymous or authenticated)
**Trigger**: Contribute screen → Transparency reports link, or app announcement
**Preconditions**: None

**Steps:**
1. Transparency reports list (by year).
2. Tap a year → report screen with:
   - Total received per operation
   - Total spent per operation
   - Breakdown of costs (server, AI, fees, etc.)
   - Plans for coming year
   - Author note (signed by admin)
3. Read; share if desired.

**Postconditions**: Trust reinforced.

## F14 — Edit / unpublish own content

**Actor**: Author of the content
**Trigger**: Publish tab → Published → tap own item → Edit / Unpublish
**Preconditions**: Signed in; own the content

**Steps (edit):**
1. Tap **Edit** → opens editor.
2. Changes saved as a new draft initially; user chooses **Publish update** to make changes live.
3. If significant change detected (AI compares before/after), service plans referencing this content get a soft "Updated" badge on the element.

**Steps (unpublish):**
1. Tap **⋯** → **Unpublish** → confirmation modal.
2. Content becomes private (visibility = private). Service plans that referenced it now show element as "Content removed by author — replace or remove."
3. Reversible — user can republish from drafts.

**Postconditions**: Content state updated; dependent plans flagged appropriately.

## F15 — Past service archive lookup

**Actor**: Authenticated user
**Trigger**: Plans tab → "View archive"
**Preconditions**: Signed in; has past services

**Steps:**
1. Archive opens — list of past plans sorted by date.
2. Filter by theme, audience, or year.
3. Tap a past plan → read-view of the plan as it was on its date.
4. Action: **Duplicate as new plan** — copies elements into a new draft with today's date.

**Postconditions**: Past plans browsable; can serve as templates for future services.

## F16 — Sign in (returning user)

**Actor**: Returning user, not currently signed in
**Trigger**: Tapping a gated feature, or Account tab "Sign in" button
**Preconditions**: App installed, has account

**Steps:**
1. **Sign-in modal** appears.
2. User picks: Google / Apple / Email.
3. If email: enters email → magic link sent → tap from email → returns to app, signed in.
4. Device-level preferences (recent views, language) optionally offered to merge with account.

**Postconditions**: User signed in; session token stored.

## F17 — Update profile

**Actor**: Authenticated user
**Trigger**: Account → Profile → Edit
**Preconditions**: Signed in

**Steps:**
1. **Edit Profile screen** opens with fields: photo, display name, bio, church/affiliation, preferred language(s).
2. User edits, taps Save.
3. Confirmation toast.

**Postconditions**: Profile updated; visible to others.

## F18 — Manage language preferences

**Actor**: Authenticated user
**Trigger**: Account → Settings → Languages
**Preconditions**: Signed in (or anonymous via Settings)

**Steps:**
1. **Language Preferences screen**:
   - App language: English / Bahasa Indonesia
   - Content languages (multi-select): English / Bahasa Indonesia / Both
2. Save.

**Postconditions**: All language-dependent UI updates immediately.

## F19 — Manage notifications

**Actor**: Authenticated user
**Trigger**: Account → Settings → Notifications
**Preconditions**: Signed in

**Steps:**
1. **Notifications Settings screen** lists categories with toggles (defaults per §14).
2. User toggles individual categories on/off.
3. Settings persist immediately.

**Postconditions**: Future notifications respect preferences.

## F20 — Request account deletion

**Actor**: Authenticated user
**Trigger**: Account → Settings → Privacy & Data → Delete Account
**Preconditions**: Signed in

**Steps:**
1. **Delete Account screen** explains what happens: profile removed, content anonymized to "Deleted user," favorites/follows removed, plans deleted.
2. User types "DELETE" to confirm.
3. Tap **Permanently Delete** → confirmation modal.
4. Account deletion queued (7-day soft delete to allow reversal).
5. User signed out; receives confirmation email.

**Postconditions**: Account in "pending deletion" state for 7 days; signing in within 7 days cancels deletion. After 7 days: permanent.

## F21 — Receive and act on push notification

**Actor**: Authenticated user (with notifications enabled)
**Trigger**: System push received
**Preconditions**: Has granted notification permissions; relevant category enabled

**Steps:**
1. Push notification appears on device lock screen.
2. User taps → app opens to specific deep-link (the commented element, the new content, etc.).
3. Notification marked as read; clears from notification center.

**Postconditions**: User has seen and engaged.

## F22 — Notification center

**Actor**: Authenticated user
**Trigger**: Bell icon on home screen, or Account → Notifications
**Preconditions**: Signed in

**Steps:**
1. **Notification Center screen** lists all notifications, grouped by today / yesterday / earlier.
2. Each entry shows category icon, brief text, timestamp.
3. Tap → deep-link to relevant content.
4. Long-press → mark as read / delete.
5. "Mark all as read" button at top.

**Postconditions**: Notifications managed.

## F23 — App update / version migration

**Actor**: All users
**Trigger**: App opens after update from store
**Preconditions**: New version installed

**Steps:**
1. Optional **"What's new"** modal (one-time per major update) — 2–3 cards, dismissible.
2. App proceeds normally.

**Postconditions**: User aware of changes.

## F24 — Offline use

**Actor**: Any user
**Trigger**: Network unavailable
**Preconditions**: App opened with cached content

**Steps:**
1. App opens to cached home content.
2. Banner at top: "You're offline. Recently viewed content is available."
3. Browsing cached content works.
4. Attempting actions that need network: friendly error "Try again when you're online."
5. Drafts being edited are saved locally; sync queued for next online moment.

**Postconditions**: User can read; writes queue.

## F25 — Featured content rotation

**Actor**: Admin (internal flow)
**Trigger**: Weekly curation cycle
**Preconditions**: Admin access

**Steps:**
1. Admin opens admin surface → Featured.
2. Reviews candidates (high-upvote new content, seasonal relevance, content from underrepresented authors).
3. Picks 5–10 items for Featured This Week.
4. Adds optional editorial note per item.
5. Publishes; takes effect immediately on user home screens.

**Postconditions**: Home feed refreshed.

---

# 9. Screen Inventory

A comprehensive list of every screen, grouped by area. Each entry: purpose, entry points, key elements.

## 9.1 Onboarding screens
- **Welcome 1 / 2 / 3** — first-launch carousel; skippable.
- **Post-signup tour 1–4** — short feature highlights after first sign-in.

## 9.2 Authentication screens
- **Sign-in modal** — 3 method buttons.
- **Email entry** — input field + send link.
- **Check your email** — confirmation screen with retry option.
- **Magic link landing** — opens app from email, signs in, lands on home.

## 9.3 Home tab screens
- **Home** — featured + trending + categories; logged-in additions (continue working, follows).
- **Search** — input, suggestions, recent searches.
- **Search results** — filter chips, sort menu, result list.
- **Category browse (Sermons / Songs / Games)** — filterable list view.
- **Content detail (Sermon)** — title, metadata, body, related, actions.
- **Content detail (Game)** — title, metadata, instructions, related, actions.
- **Content detail (Song)** — title, metadata, links, related, actions.
- **Author profile** — bio, content count, upvote total, follower count, content list, follow button.

## 9.4 Plans tab screens
- **Plans list** — upcoming, shared with me, past archive link.
- **New plan setup** — date, theme, audience, language, length.
- **Starter plan proposal** — generated elements with swap controls.
- **Plan editor** — element list, reorder, add, share, save, finalize.
- **Element editor** — per-element detail with linked content, notes, responsible party.
- **Share dialog** — visibility, invite link, team members.
- **Past plans archive** — filterable list of past services.

## 9.5 Publish tab screens
- **My Content** — drafts, published, shared with team.
- **New content type picker** — sermon / game / song.
- **Sermon: How do you want to start?** — three entry modes.
- **Sermon: AI draft setup** — topic, audience, tone, length, passages, language.
- **Sermon: Outline editor** — title, sections, voice input, autosave.
- **Sermon: Preview** — read-view.
- **Sermon: Publish dialog** — visibility, publish button.
- **Game editor** — full form.
- **Song entry form** — full form.
- **AI Pre-Screen modal** — concerns, edit or publish anyway.

## 9.6 Account tab screens
- **Account home** — profile summary, links to sub-screens.
- **Edit profile** — photo, name, bio, church, languages.
- **Settings** — sub-screen list.
- **Language preferences** — toggles.
- **Notification preferences** — category toggles.
- **Privacy & data** — sign out, delete account, manage data.
- **About** — version, credits, terms, privacy policy.
- **My favorites** — list of favorited content.
- **Following / Followers** — list of authors.
- **My teams** — list of teams + invites.
- **My contributions** — past contributions + recurring management.
- **Notification center** — full notification log.

## 9.7 Contribute screens
- **Contribute home** — framing + active operations.
- **Operation detail** — full description, progress, contribute button.
- **Contribution flow** — amount, frequency, summary, continue.
- **Payment processor** — external (webview).
- **Contribution success** — thanks + impact line.
- **Transparency reports list** — by year.
- **Transparency report detail** — full report.

## 9.8 Shared / modal screens
- **Add to plan** sheet — pick from user's draft plans.
- **Report content** modal — reason + note.
- **Confirmation dialogs** — destructive actions.
- **Toast notifications** — non-blocking confirmations.
- **Bottom sheets** — filters, sorts, language pickers.

**Total screens (v1)**: approximately 50, including modals and minor variations.

---

# 10. UI Component Library

A conceptual component inventory. Specific styling per Visual Design System (§21).

## 10.1 Buttons
- **Primary** — filled, amber, used for main CTAs (Publish, Suggest a starter plan, Save).
- **Secondary** — outline, dark text on cream, used for alternative actions (Start from blank, Edit).
- **Tertiary / text** — text-only, used for low-priority links (Skip, Cancel).
- **Destructive** — outline red, used for delete/remove (Unpublish, Delete account).
- **Icon button** — circular, used for compact actions (heart, share, more).

States: default / pressed / disabled / loading.

## 10.2 Cards
- **Content card (small)** — for carousels: icon, title, theme tag, author, upvote count.
- **Content card (large)** — for lists: same fields + length and short preview.
- **Plan card** — date, theme, element count, status badge.
- **Operation card** — icon, title, description, progress bar, period, CTA.
- **Author card** — photo, name, content count, upvote total, follow button.

## 10.3 List items
- **Element row** (in plan editor) — drag handle, icon, title, duration, chevron.
- **Comment row** — author, body, timestamp, edit/delete.
- **Notification row** — category icon, body, timestamp, read state.
- **Tag pill** — small rounded label.
- **Settings row** — label, current value, chevron.

## 10.4 Forms
- **Text input** (single-line)
- **Text area** (multi-line, expandable)
- **Picker** (date, time, single-choice)
- **Radio group**
- **Checkbox group / multi-select**
- **Toggle switch**
- **Search input** with clear button
- **Tag selector** with autocomplete
- **Voice input button** (mic icon)

States: default / focused / filled / error / disabled.

## 10.5 Feedback components
- **Toast** — non-blocking, top of screen, auto-dismiss after 3s.
- **Modal** — full-screen-blocking confirmations and forms.
- **Bottom sheet** — partial-screen contextual choices.
- **Banner** — top-of-screen persistent (offline indicator, account suspended notice).
- **Snackbar** — bottom-of-screen with action (e.g., "Removed. Undo").
- **Loading skeleton** — gray placeholder shapes during loads.
- **Empty state** — illustration + message + CTA.
- **Error state** — apologetic message + retry CTA.

## 10.6 Indicators
- **Progress bar** — for operations, multi-step flows.
- **Badge** — for unread counts, status indicators.
- **Avatar** — circular, with fallback to initials.
- **AI-assisted flag** — small pill with sparkle icon.

## 10.7 Navigation components
- **Top app bar** — title, back button, optional right-side actions.
- **Bottom tab bar** — 4 tabs with icons + labels.
- **Tab navigator** (within a screen) — for category switching.
- **Breadcrumb** (rare; used in nested settings).

---

# 11. Interaction Patterns

## 11.1 Navigation gestures
- **Push (slide right-to-left)** — going deeper.
- **Pop (swipe right edge)** — going back; iOS edge-swipe standard.
- **Modal up (slide bottom-to-top)** — modal screens.
- **Modal down (swipe down on modal handle)** — dismiss modal.
- **Sheet up** — bottom sheet appears.
- **Tab switch** — instant.

## 11.2 Content gestures
- **Tap** — primary activation.
- **Long-press** — secondary actions (delete, edit on notifications and comments).
- **Swipe-to-delete** — on lists (drafts, favorites, plans).
- **Drag handle** — on plan elements to reorder.
- **Pull-to-refresh** — on home, lists, search results.
- **Pinch-zoom** — disabled (text scaling handled via system font size preference).

## 11.3 Feedback
- **Haptic feedback** — light tap on button press, medium on success, heavy on error.
- **Sound** — none by default; system sounds for notifications only.
- **Animation** — short (200–300ms), purposeful, reduced-motion-respecting.
- **Toasts** — appear at top, slide in/out, 3-second auto-dismiss.

## 11.4 Saving patterns
- **Autosave** — every 30 seconds and on field blur, for sermon outlines and plan edits.
- **Manual save** — for forms with discrete completion (profile edit, content metadata).
- **Implicit save** — toggles, radio buttons, settings save on change.
- **Save indicator** — small "Saved" text near top of editor, fades after 2s.

## 11.5 Confirmation patterns
- **Inline confirmation** — for reversible actions ("Removed. Undo" snackbar).
- **Modal confirmation** — for destructive irreversible actions (delete account, unpublish, finalize).
- **No confirmation** — for trivially reversible actions (favorite, upvote, follow).

## 11.6 Loading patterns
- **Skeleton placeholders** — on content lists.
- **Spinner** — only for short blocking loads (<3s).
- **Progress bar** — for known-duration tasks.
- **AI thinking indicator** — soft pulsing dot for AI generation (avoid spinner — feels mechanical).

---

# 12. AI Integration Points

This section catalogs every place AI appears in the app, at the UX level.

## 12.1 AI sermon outline generation

**Trigger**: Publish → New sermon → "Use AI to draft."
**Inputs**: topic, audience, tone, length, scripture references, language.
**Output**: Structured outline with title and 3–5 sections.
**User controls**:
- Edit any section after generation.
- Regenerate single section or full outline.
- Discard and start over.
**Fallbacks**: if generation fails, retry button + "Write from scratch" option.
**Important constraints**: AI does NOT quote scripture verbatim; only references passages by reference (e.g., "see Romans 8:28"). UI clearly states this.
**Flag**: Output is auto-tagged AI-assisted, badge persists.

## 12.2 AI game suggestion

**Trigger**: Publisher → New game → "Help me describe this game," or Service Builder element swap → "AI suggest."
**Inputs**: theme, audience, group size, time available, energy level.
**Output**: Generated game with title and instructions, or suggestions from existing library.
**Controls**: edit, regenerate, accept.
**Constraints**: Generated games are flagged AI-assisted.

## 12.3 AI worship set curation

**Trigger**: Service Builder → starter plan generation (within), or "Suggest songs" in plan editor.
**Inputs**: theme, language, set length, position-in-service (opener/worship/response/closer).
**Output**: Ordered list of 3–5 songs from existing song library, with optional medley pairings.
**Controls**: swap individual songs, regenerate set, accept.
**Constraints**: Only curates from existing library — does not generate new songs.

## 12.4 AI starter service plan

**Trigger**: New service plan setup → "Suggest a starter plan."
**Inputs**: theme, audience, language, target length.
**Output**: Complete service plan with elements (icebreaker + worship set + sermon outline + response + closing), each with "why this was picked" rationale.
**Controls**: swap, remove, regenerate full plan, or accept.
**Constraints**: Sermon slot may contain AI-generated outline if no matching published sermon exists in library; flagged accordingly.

## 12.5 AI pre-screen on publish

**Trigger**: User taps "Publish to public library" on any content.
**Inputs**: Full content body.
**Output**: Pass / Flag with specific concerns.
**User experience**:
- Pass: silent; content publishes normally.
- Flag: modal appears with bulleted concerns; [Edit draft] or [Publish anyway].
**Concerns checked**:
- Fabricated scripture references
- Potentially heretical doctrinal claims (broad, conservative bar)
- Likely copyright violations (e.g., verbatim song lyrics)
- Spam or promotional content
- Profanity or inappropriate content
**Constraint**: never a hard block — author has agency.

## 12.6 AI tag suggestion

**Trigger**: After saving any content draft.
**Inputs**: Content body.
**Output**: 2–4 suggested tags from controlled vocabulary.
**Controls**: accept all, accept some, ignore.

## 12.7 AI translation (phase 2)

**Trigger**: On content detail, tap "Translate."
**Inputs**: Content body + target language.
**Output**: Translated read-view.
**Controls**: revert to original; "Mark as verified" (phase 3 only).
**Constraint**: Translation is ephemeral by default — not stored, regenerated each view.

## 12.8 AI usage limits

- **Per-user monthly cap**: e.g., 30 AI-generations per month. Tracked in account → displayed in Settings → AI usage.
- **Communicated as fairness**, not a paywall ("To keep Pelita free and AI costs sustainable...").
- **Cap resets monthly** on the user's signup anniversary day.
- **Override**: tied to contribution levels in phase 3 (top contributors get higher caps).

---

# 13. Trust, Safety & Moderation System

## 13.1 Layered defenses

1. **AI pre-screen on publish** (§12.5) — catches obvious issues at upload.
2. **Community reporting** (§F10) — distributes detection across all users.
3. **Upvote system** — surfaces quality; downvotes deliberately absent.
4. **Author profiles** — accountability via identity (no anonymous authoring).
5. **Admin moderation queue** — final review for ambiguous cases.
6. **Phase 2: continuous AI moderation** — periodic scan of published content for emerging issues.

## 13.2 Upvote system rules
- One upvote per user per content piece.
- Reversible (toggle).
- Upvote contributes to: content ranking on home, search relevance, author's total upvote count.
- No downvotes — users who dislike content can ignore, hide, or report.
- "Hide" — local-only; never see this content again in feeds.
- No upvote gaming detection in v1; phase 2 may add velocity-based heuristics.

## 13.3 Reporting workflow
- User reports → admin queue (sorted by priority).
- Multiple reports on same content escalate priority.
- Admin actions: dismiss / warn / unpublish / suspend / ban.
- Reporter notified of resolution (configurable).
- Reported author notified only when action is taken against their content.

## 13.4 Admin notification triggers
- New report received (batched daily by default; immediate for urgent categories).
- Override-published content awaiting review.
- Suspended account login attempt.
- High-volume reports from single user (potential abuse).

## 13.5 Suspension & ban

**Suspension** (temporary, 1–30 days):
- User can read.
- Cannot create, publish, comment, upvote.
- Banner explains why and duration.
- Can appeal via support email.

**Ban** (permanent):
- Account inaccessible.
- Content unpublished and anonymized.
- Email blocklisted to prevent re-creation under same address.

## 13.6 Account verification (phase 3)
- Verified leader badge — earned by submitting church reference + email verification.
- Visible on author profile and content cards.
- Does not unlock any features (the app is uniformly free); is purely a trust signal.

---

# 14. Notification System

## 14.1 Channels
- **Push notifications** (system-level) — for time-sensitive items.
- **In-app notification center** (bell icon) — for all notifications.
- **Email** — for moderation actions, contribution receipts, transparency reports.

## 14.2 Trigger map

| Category | Trigger | Channels | Default |
|---|---|---|---|
| Team activity | Plan shared with you | push + in-app | **On** |
| Team activity | Comment on your plan | push + in-app | **On** |
| Team activity | Member joined your team | in-app | **On** |
| Service reminder | T-24h, T-1h before plan date | push | Off (per-plan opt-in) |
| Author milestone | Content reached 10/50/100/500 upvotes | in-app | Off |
| Followed authors | New content from someone you follow | in-app | Off |
| Moderation | Your content reported | in-app + email | **On** (always) |
| Moderation | Your content actioned | push + in-app + email | **On** (always) |
| App | New feature, transparency report, fundraising campaign | in-app | Off (opt-in) |
| Contribute | Recurring contribution upcoming (3 days prior) | email | **On** |
| Contribute | Contribution failed | push + email | **On** |

## 14.3 Per-category controls
- All categories appear in Settings → Notifications.
- Each has an on/off toggle.
- Moderation cannot be turned off (required for safety transparency).
- "Snooze all" option for 1 day / 1 week.

## 14.4 Notification copy principles
- Personal: use user's name where appropriate.
- Specific: "Ruth commented on your sermon outline," not "Activity on your content."
- Restrained: never marketing-flavored.
- Bilingual: copy stored in both EN and ID; respect account language.

---

# 15. Contribute System

## 15.1 Operations lifecycle

1. **Created** (admin): operation defined with title, description (EN+ID), goal, period, optional deadline.
2. **Upcoming**: scheduled but not yet visible to users.
3. **Active**: visible on Contribute screen, accepting contributions.
4. **Funded**: goal reached. Card shows "Funded — thank you" for 7 days, then removed from active list.
5. **Period reset** (recurring only): on the first of each month, raised amount resets, goal recurs.
6. **Archived**: kept for transparency reporting; not user-visible.

## 15.2 Operation types

| Type | Behavior |
|---|---|
| Recurring monthly | Resets every month; carry-over of overage at admin discretion |
| Recurring annual | Resets annually |
| One-time | Closes when funded; archived after |
| Time-bound | Has deadline; closes when funded OR deadline reached |

## 15.3 Contribute flow detailed

1. **Contribute screen** — see §F12.
2. **Operation detail** (optional drill-in) — full description, progress, recent contributors count (no names), CTA.
3. **Amount selection** — preset chips ($5/$10/$25/$50) + custom field.
4. **Frequency selection** — one-time / monthly. Monthly only for recurring operation types; for one-time operations, only one-time available.
5. **Summary** — amount, processor fees (estimated), net to Pelita.
6. **Payment processor** — external (Stripe, Midtrans for ID market, or similar). Webview or native sheet.
7. **Confirmation** — return to app, success screen + thanks.
8. **Receipt** — emailed.

## 15.4 Recurring management

- Account → My Contributions shows all active recurring + past contributions.
- Each recurring entry: operation, amount, next charge date, [Modify amount] [Pause] [Cancel] buttons.
- Cancellation: immediate, no penalties, no questions.

## 15.5 Transparency report generation

- Annual cycle (calendar year).
- Admin compiles data from operations: total received, total spent per category.
- Categories: server infrastructure, AI services, payment processor fees, content seed (initial), tooling, miscellaneous.
- Report includes:
  - Per-operation summary
  - Aggregate financials
  - Year-over-year comparison (from year 2)
  - Plans for next year
  - Signed letter from admin/operator
- Published as: in-app screen (Account → Contribute → Transparency reports) + email to all opt-in contributors.

## 15.6 Tax / nonprofit considerations

- v1: not registered as a nonprofit. Contributions are gifts, not tax-deductible. State this clearly.
- Phase 3+: consider nonprofit registration in Indonesia and/or US for tax-deductible status if scale warrants.

---

# 16. Onboarding System

## 16.1 First-launch flow (anonymous)
- 3 swipeable welcome cards (§F2).
- Skippable at any step.
- Once dismissed, never shown again on this device.

## 16.2 Post-signup tour
- Triggered after first successful sign-in.
- 4 short cards: My library / Service Builder / Sharing with team / Author profile.
- Each has "Try it" → drops user into relevant area.
- Skippable; can be re-triggered from Account → About → Show tour again.

## 16.3 First service plan tutorial
- Triggered first time user opens Service Builder (after creating account).
- Interactive guided wizard, 5 steps:
  1. "Let's plan a sample service. What's the theme?" → user types
  2. "Who's it for?" → user picks audience
  3. "Let me suggest some content..." → fills slots with real library content
  4. "Try swapping the song" → highlights swap button
  5. "Ready to share?" → generates preview link
- Result is a real saved draft (named "My first service plan").
- Skippable at every step; never re-triggers automatically.

## 16.4 Empty state coaching
- Each empty state offers a contextual tip and CTA.
- Examples:
  - Empty drafts list: "Create your first sermon — let AI help you start."
  - No team yet: "Share a plan with someone to start a team."
  - No favorites yet: "Tap the heart on content you want to save."

## 16.5 Feature discovery
- New features highlighted with subtle "New" badge for 7 days after release.
- No intrusive feature tours after onboarding — users discover by use.

---

# 17. Search System

## 17.1 Query types

1. **Free text** — searches title, body, author name, tag labels.
2. **Tag selection** — tap a tag pill anywhere to filter all content by that tag.
3. **Author** — tap author name to see all their content.
4. **Theme combined with filters** — refine by audience, length, language, content type.

## 17.2 Search inputs

- **Global search bar** on home — primary entry.
- **Filter chips** on search results — quick adjustments.
- **Advanced filter sheet** — all options in one place.

## 17.3 Result ranking

In order of weight:
1. **Exact title match**
2. **Tag match** (theme tags)
3. **Author match**
4. **Body content match**
5. **Recency boost** (newer content slightly favored)
6. **Quality boost** (upvotes contribute to ranking)
7. **Personalization** (logged-in users — recently viewed themes weighted slightly)

## 17.4 Filters available

- Content type (sermons / games / songs)
- Audience
- Language
- Length (for sermons and games)
- Tone (sermons)
- Group size (games)
- Mood (songs)
- AI-assisted toggle (show only human-authored / show all)

## 17.5 Sort options

- Relevance (default)
- Most upvoted
- Newest
- Shortest first (for sermons/games)

## 17.6 No-results state

- "No matches for [query]" — empty illustration.
- Suggestions: "Try a different theme" with 3–5 tag chips.
- CTA: "Or create one yourself" → Publish flow.

## 17.7 Recent searches

- Stored on device (anonymous) or account (logged in).
- Shown when search input focused but empty.
- Clearable individually or all-at-once.

---

# 18. Personalization System

## 18.1 Anonymous personalization (device-ID)

Stored locally on device:
- App language preference
- Content language preference(s)
- Recently viewed content (last 20)
- Recent searches (last 10)
- Inferred theme interests (top 5 from views)
- Onboarding completed flag

## 18.2 Authenticated personalization (account)

All anonymous data plus:
- Favorites
- Follows
- Upvotes given
- Created content references
- Plans created
- Teams joined
- Notification preferences
- Contribution history (for receipts only; never used for personalization)

## 18.3 Migration on sign-in

When an anonymous user signs in:
1. Detect device-ID data.
2. Show modal: "We noticed you've been browsing as a guest. Would you like to keep your recent activity?"
3. If accepted: merge device prefs into account.
4. If declined: account starts fresh.

## 18.4 What we don't personalize

- **Featured content** — same for everyone (curated).
- **Trending content** — same for everyone (algorithmic).
- **Search results ranking** — minimal personalization; results should be consistent.
- **Author profiles** — public and identical to all viewers.

## 18.5 Privacy of personalization

- Inferred preferences never sold, shared, or surfaced to other users.
- User can clear local data via Settings → Privacy & data.
- Logged-in users can export personal data on request.

---

# 19. Authentication & Account Management

## 19.1 Sign-in methods

- **Email + magic link** — primary. No password to remember. Link valid for 15 minutes.
- **Google Sign-In** — secondary.
- **Apple Sign-In** — required on iOS if Google is offered. Tertiary.
- **No traditional password** in v1 — magic link covers all email cases.

## 19.2 Sign-up flow

Identical to sign-in. The first time an email or social ID is used, an account is created automatically. No separate sign-up screen.

## 19.3 Session management

- Sessions persist across app launches.
- Sign-out clears session.
- Magic link sign-in re-establishes session.
- Token refresh handled silently in background.

## 19.4 Multi-device

- Same account can be signed in on multiple devices simultaneously.
- Drafts sync across devices (when network available).
- Notifications delivered to all signed-in devices.
- "Sign out of all devices" available in Settings → Privacy & data.

## 19.5 Account recovery

- Lost device: sign in on new device with same email → magic link → account restored.
- Email lost: contact support email (recovery requires identity verification; manual process in v1).

## 19.6 Email verification

- Magic link itself is the verification.
- Email changes require confirmation on new email before taking effect.

---

# 20. Admin Tooling (Internal)

These are separate from the user app — admin uses a web-based or separate-app surface.

## 20.1 Moderation queue
- List of pending reports + override-published content.
- Filters: severity, content type, age.
- Per-item view: content, reporter notes, action buttons (dismiss / warn / unpublish / suspend / ban), admin notes field.

## 20.2 Featured content management
- Curate weekly featured content.
- Search library, mark items as featured, add editorial notes.
- Schedule featured posts ahead.

## 20.3 Operations management
- Create / edit / pause / mark-funded operations.
- Set goals, periods, deadlines.
- View contribution analytics per operation.

## 20.4 Tag taxonomy management
- Add / edit / retire tags.
- Both EN and ID labels required.
- Reassign content from retired tags.

## 20.5 User management
- Search users by email or name.
- View user activity summary.
- Issue warnings, suspensions, bans.
- Manually verify leader status (phase 3).

## 20.6 Content review (seed content)
- Bulk review interface for admin-drafted seed content before launch.
- Mark as approved / needs revision / rejected.
- Queue for AI moderation pass.

## 20.7 Transparency report builder
- Auto-aggregates data from operations and contributions.
- Admin adds narrative sections + signed letter.
- Preview, then publish.

## 20.8 Analytics dashboard
- Daily/weekly active users.
- Content created per day.
- Service plans created.
- Contribution totals.
- Top performing content.
- No individual user tracking — aggregate only.

---

# 21. Visual Design System

## 21.1 Identity recap
- **Name**: Pelita (Indonesian for "oil lamp"; biblical reference Psalm 119:105).
- **Feel**: candlelight in a quiet room — warm, reverent, well-made.

## 21.2 Color palette

| Role | Color | Approximate hex |
|---|---|---|
| Primary (flame) | Warm amber | `#E8A53D` |
| Secondary (night) | Deep midnight navy | `#1A2238` |
| Surface | Cream | `#FBF7F0` |
| Text primary | Near-black | `#1A1A1A` |
| Text secondary | Warm gray | `#5A5A5A` |
| Border / divider | Light warm gray | `#E5E0D7` |
| Success | Sage green | `#7A9E7E` |
| Warning | Soft ochre | `#D4923A` |
| Destructive | Muted brick red | `#B8554B` |

## 21.3 Typography

- **Display / Headings**: humanist serif (Fraunces / Crimson Pro / Spectral).
- **Body**: clean modern sans-serif (Inter / DM Sans / Plus Jakarta Sans).
- **Sizes** (rough scale, adjust per platform):
  - H1: 28pt
  - H2: 22pt
  - H3: 18pt
  - Body: 16pt
  - Caption: 13pt
  - Micro: 11pt
- **Weights**: Regular, Medium, Semibold. Avoid extreme weights.

## 21.4 Spacing system

8-point grid:
- 4 — tight inline gaps
- 8 — element padding
- 16 — section padding
- 24 — between cards
- 32 — major section breaks
- 48 — top of screen

## 21.5 Iconography

- Line icons, 24x24 base size.
- Stroke weight 1.5–2pt.
- Slightly rounded corners.
- Avoid heavy religious symbols (crosses, doves) in chrome.

## 21.6 Imagery

- Photos when used: warm-toned, candid, never stock-feeling.
- Illustrations: simple, hand-drawn-esque, muted palette.
- App icon: simplified lamp silhouette with flame, amber on navy background.

## 21.7 Motion

- Default duration: 250ms for transitions.
- Easing: ease-out for incoming, ease-in for outgoing.
- AI thinking indicator: 1.2s pulse.
- Respect `reduce motion` system setting — disable non-essential animations.

---

# 22. Accessibility

## 22.1 Touch targets
- Minimum 44x44 points (iOS standard) for tappable elements.
- 8-point minimum spacing between adjacent targets.

## 22.2 Color contrast
- Body text: 7:1 contrast ratio (WCAG AAA).
- UI elements: 4.5:1 minimum (WCAG AA).
- Never rely on color alone — pair with icons or text.

## 22.3 Screen reader
- All interactive elements have descriptive labels.
- Decorative icons marked as hidden.
- Headings properly leveled for navigation.
- Form fields associated with labels.
- Dynamic content announced (toasts, errors).

## 22.4 Reduced motion
- System preference respected: disable parallax, slide transitions, AI thinking pulse.
- Replace with instant transitions or fades.

## 22.5 Font scaling
- Support system font size preferences.
- Layouts adapt without breaking (no fixed-height elements containing text).

## 22.6 Color blindness
- Don't rely on red/green distinction alone.
- Use icons or patterns alongside color cues.

## 22.7 Language clarity
- Plain language at appropriate reading level.
- Avoid jargon outside context (religious or technical).
- Provide tooltips for ambiguous terms.

---

# 23. Privacy & Data

## 23.1 Data collected

**Anonymous users**:
- Device ID (locally stored, anonymized hash)
- Language preferences
- Browsing activity (local only)

**Authenticated users**:
- Email
- Display name
- Profile photo (optional)
- Bio, church affiliation (optional)
- Activity: favorites, follows, content created, plans, comments, upvotes, reports
- Contribution history (for receipts)
- Session info

## 23.2 Data NOT collected
- No precise location.
- No contact lists.
- No device fingerprinting beyond what's needed for sessions.
- No third-party tracking (no Facebook pixel, no analytics that share with advertisers).

## 23.3 Data retention
- Active accounts: indefinite while active.
- Deleted accounts: 7-day grace period for recovery; then permanent deletion with content anonymization.
- Anonymous device data: cleared on app uninstall.
- Contribution records: retained for tax/audit purposes per local law (minimum required).

## 23.4 Data sharing
- **Never sold.**
- Service providers (payment processor, AI provider, hosting) under strict data-processing agreements.
- Legal requests honored only when legally required.

## 23.5 User rights
- View all data: Settings → Privacy & data → Export my data.
- Delete account (and most data): Settings → Privacy & data → Delete account.
- Withdraw consent for specific processing: Settings.
- Indonesian users covered by PDP Law (UU PDP 2022).
- EEA users covered by GDPR.
- California users covered by CCPA.

## 23.6 Cookies / local storage
- Minimal: language preference, session token, recent views, drafts in progress.
- No third-party trackers.

## 23.7 Children
- App is intended for 13+ (16+ in EEA without parental consent).
- Sign-up does not collect age but Terms specify minimum.
- No targeted advertising — moot for under-13 protection.

## 23.8 Terms of Service & Privacy Policy
- Both required at launch.
- Plain-language summaries at top; full legal below.
- Translated to both EN and ID.
- Linked from Settings → About and at sign-up.

## 23.9 Content licensing
- User-submitted public content licensed under **Creative Commons BY 4.0** by default.
- Author retains copyright; community may share with attribution.
- Stated clearly at publish time.
- Alternative: user can pick "All rights reserved" — content browsable but not adaptable.

---

# 24. Edge Cases & Failure Modes

## 24.1 Network conditions

- **Offline**: cached content browseable; writes queued; banner indicates state.
- **Slow network**: skeleton loaders; "Still loading..." after 5s; "Tap to retry" after 10s.
- **Connection lost mid-action**: action queued or saved locally; banner indicates.
- **Reconnect**: queued writes sync silently; user sees toasts only on conflicts or failures.

## 24.2 Concurrent editing

- Service plans: only one editor (author) in v1. Team members are read-only. No conflict possible.
- Sermon drafts: single user; multi-device sync uses last-write-wins with version timestamp.
- Future phase: real collaborative editing requires explicit design (deferred).

## 24.3 Content state transitions
- **Sermon used in someone's plan, then unpublished**: plan element shows "Content removed by author — replace or remove." User can replace, remove, or keep as historical reference.
- **Author deletes account, their content was referenced**: content anonymized (author = "Deleted user"), remains in library, still referenceable.
- **Tag retired while in use**: content reassigned to successor tag; transparent to authors.

## 24.4 Account edge cases
- **Pending deletion + sign-in attempt**: signing in within 7 days cancels deletion automatically.
- **Banned account + sign-in attempt**: error message; no app access.
- **Email change while signed in**: requires confirmation on new email.

## 24.5 Payment edge cases
- **Payment fails**: clear error; suggest retry or different method; no account action taken.
- **Recurring contribution fails**: 3 retry attempts over 7 days; if all fail, recurring paused with email notice; user can resume.
- **Refund request**: handled via support email; refund issued via payment processor; contribution record marked refunded.

## 24.6 Moderation edge cases
- **User reports themselves**: prevented in UI; backend rejects with friendly message.
- **Mass reporting (coordinated)**: detected by clustering — multiple reports from accounts created in short window → admin notification.
- **Counter-reports** (author reports their reporter): processed normally; admin reviews.

## 24.7 Onboarding edge cases
- **Returning user from old version**: skip onboarding; show "What's new" if applicable.
- **Cleared app data**: treated as fresh install; onboarding re-shown.
- **Onboarding interrupted (phone call)**: state preserved; resume on next launch.

## 24.8 AI failure modes
- **Generation timeout**: clear error; retry button + fallback to manual.
- **Generation rejected** (e.g., AI provider safety filter): "Couldn't generate — try different inputs."
- **Quota exhausted (monthly cap)**: friendly notice; "Resets on [date]."
- **Inappropriate AI output (rare)**: user has all controls to discard; report option visible.

## 24.9 Time zone & date handling
- All service plan dates in user's local time zone.
- Recurring contributions in user's time zone.
- Notifications respect local "do not disturb" hours (system-level).

---

# 25. Launch Readiness Checklist

Before public launch, the following must be complete.

## 25.1 Content readiness
- [ ] 30 sermons reviewed and published (mix of EN and ID).
- [ ] 10 games reviewed and published (mix of EN and ID).
- [ ] 100 songs reviewed and added (mix of EN and ID).
- [ ] All seed content tagged correctly per taxonomy.
- [ ] At least 5 trusted contributing authors with completed profiles.

## 25.2 Feature readiness
- [ ] All Phase 1 features functional (see Roadmap in earlier specs).
- [ ] Service Builder "Suggest a starter plan" works reliably with sample inputs.
- [ ] Publisher AI sermon drafting works in both EN and ID.
- [ ] AI pre-screen functional (passes through to admin queue on flag).
- [ ] Moderation queue admin tool operational.
- [ ] Contribute flow operational including payment processor integration.
- [ ] Notification system operational with category controls.
- [ ] All onboarding flows complete.

## 25.3 Legal & policy
- [ ] Terms of Service published in EN + ID.
- [ ] Privacy Policy published in EN + ID.
- [ ] Cookie / data notice on first launch.
- [ ] Content license clearly stated at publish.
- [ ] App store listings (Apple, Google) include required disclosures.
- [ ] Tax/legal status of donations clearly stated.

## 25.4 Quality
- [ ] All UI strings translated EN ↔ ID.
- [ ] Accessibility audit completed (contrast, screen reader, touch targets).
- [ ] Tested on minimum iOS / Android versions.
- [ ] Crash rate <0.5% in beta.
- [ ] Offline mode verified.

## 25.5 Operations
- [ ] Support email active and monitored.
- [ ] Initial admin operations published (server costs, AI fund, seed content).
- [ ] First transparency report draft template ready.
- [ ] Initial featured content selected for week 1.
- [ ] Backup and recovery procedures verified.

## 25.6 Pre-launch beta
- [ ] 10–20 invited leaders using app for 4–6 weeks.
- [ ] Feedback incorporated.
- [ ] At least one full service planned and executed using the app.

---

# 26. Open Questions & Future Considerations

## 26.1 Open questions (no decision needed before MVP)
- **Featured content cadence** — weekly? monthly? Tied to liturgical calendar?
- **Onboarding personalization** — ask new user about their role (worship leader / pastor / volunteer / attendee) to tailor initial content? Or keep it neutral?
- **Email digest** — optional weekly digest of new content from followed authors?
- **Author "claim" of legacy content** — if seed content was admin-drafted on behalf of a trusted author, can they later claim/edit it?

## 26.2 Phase 2 considerations
- Bible API integration (multiple translations EN + ID).
- AI translation feature.
- Past plan duplication shortcuts.
- Author follows recommendations ("you might also follow...").
- Photo support for game instructions.

## 26.3 Phase 3 considerations
- Real church workspaces with verification.
- Volunteer moderator program.
- Verified leader badges.
- Web companion app.
- Presenter mode for live service.

## 26.4 Phase 4+ aspirations
- Lyrics + chord charts (licensing dependent).
- Video for game demos.
- Liturgical calendar integration with auto-suggestions.
- Cross-language content discovery and translation marketplace.
- Sermon series management (multi-part plans).

## 26.5 Long-term ethical questions
- How does AI assistance scale without diluting authentic human voice?
- At what point does community moderation need formal governance?
- Should Pelita ever support non-Christian religious content? (Current answer: no — focused product is a better product.)
- How does the project remain sustainable if it grows beyond a solo developer? Co-op model? Foundation?

---

*End of specification. This document defines Pelita end-to-end at the product and UX level. Implementation choices are intentionally left open for the developer.*

*Reply to drill into any section, draft specific copy (onboarding cards, terms of service summary, notification strings, etc.), or pivot to launch planning.*
