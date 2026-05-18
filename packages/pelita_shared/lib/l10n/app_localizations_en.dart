// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Pelita';

  @override
  String get tabHome => 'Home';

  @override
  String get tabPlans => 'Plans';

  @override
  String get tabPublish => 'Publish';

  @override
  String get tabAccount => 'Account';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountMemberSince => 'Member since 2024';

  @override
  String get accountSectionLibrary => 'YOUR LIBRARY';

  @override
  String get accountSectionPelita => 'PELITA';

  @override
  String get accountSectionSettings => 'SETTINGS';

  @override
  String get accountFooter => 'PELITA · V1.0.3 · MADE WITH CARE';

  @override
  String get accountStatPublished => 'published';

  @override
  String get accountStatFollowers => 'followers';

  @override
  String get accountStatUps => 'ups';

  @override
  String get accountChurchRole => 'Gereja Anugerah · Worship leader';

  @override
  String get rowFavorites => 'Favorites';

  @override
  String get rowFollowing => 'Following';

  @override
  String get rowTeams => 'Teams';

  @override
  String get rowNotifications => 'Notifications';

  @override
  String get rowContribute => 'Contribute';

  @override
  String get rowTransparency => 'Transparency';

  @override
  String get rowAIUsage => 'AI usage';

  @override
  String get rowLanguage => 'Language';

  @override
  String get rowPrivacyData => 'Privacy & data';

  @override
  String get rowSignOut => 'Sign out';

  @override
  String valueNotificationsNew(int count) {
    return '$count new';
  }

  @override
  String get valueContributeMonthly => '\$25/mo';

  @override
  String get valueYearInReview => 'Year in review';

  @override
  String get valueAIUsageThisMonth => '12 / 30 this mo';

  @override
  String get valueLanguageEnglish => 'English';

  @override
  String get valueLanguageIndonesian => 'Bahasa Indonesia';

  @override
  String get valueNotificationsOnCount => '4 of 8 on';

  @override
  String get editProfileTitle => 'Edit profile';

  @override
  String get save => 'Save';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get fieldDisplayName => 'Display name';

  @override
  String get fieldBio => 'Bio';

  @override
  String get fieldChurch => 'Church / affiliation';

  @override
  String get fieldRole => 'Role';

  @override
  String get fieldLanguagesWriteIn => 'Languages I write in';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionGeneral => 'General';

  @override
  String get settingsSectionAI => 'AI';

  @override
  String get settingsSectionNotifications => 'Notifications';

  @override
  String get settingsSectionPrivacyData => 'Privacy & data';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsDefaultPlanLength => 'Default plan length';

  @override
  String get valueMatchSystem => 'Match system';

  @override
  String valueMinutes(int n) {
    return '$n min';
  }

  @override
  String get settingsAIUsageMonth => 'AI usage this month';

  @override
  String get settingsShowAILabels => 'Show AI labels';

  @override
  String get settingsAutoScreen => 'Auto-screen on publish';

  @override
  String get valueOn => 'On';

  @override
  String get valueOff => 'Off';

  @override
  String get valueYes => 'Yes';

  @override
  String get valueNo => 'No';

  @override
  String get valueAIUsageRatio => '12 / 30';

  @override
  String get settingsServiceReminders => 'Service reminders';

  @override
  String get settingsCommentsShared => 'Comments on shared plans';

  @override
  String get settingsNewFromFollow => 'New from people you follow';

  @override
  String get settingsPelitaNews => 'Pelita news';

  @override
  String get settingsShowInSearch => 'Show me in search';

  @override
  String get settingsExportData => 'Export my data';

  @override
  String get settingsDeleteAccount => 'Delete my account';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsMarkAllRead => 'Mark all read';

  @override
  String get sectionToday => 'Today';

  @override
  String get sectionYesterday => 'Yesterday';

  @override
  String get sectionEarlier => 'Earlier';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String favoritesSavedCount(int count) {
    return '$count saved';
  }

  @override
  String get chipAll => 'All';

  @override
  String chipSermonsCount(int count) {
    return 'Sermons · $count';
  }

  @override
  String chipGamesCount(int count) {
    return 'Games · $count';
  }

  @override
  String chipSongsCount(int count) {
    return 'Songs · $count';
  }

  @override
  String get followingTitle => 'Following';

  @override
  String followingChipFollowing(int count) {
    return 'Following · $count';
  }

  @override
  String followingChipFollowers(int count) {
    return 'Followers · $count';
  }

  @override
  String get btnFollowing => 'Following';

  @override
  String get teamsTitle => 'Teams';

  @override
  String teamsEyebrowCount(int count) {
    return 'You\'re on $count teams';
  }

  @override
  String get btnSettings => 'Settings';

  @override
  String get teamsJoinTitle => 'Join with an invite link';

  @override
  String get teamsJoinSub =>
      'Paste a link someone sent you, or scan a QR code.';

  @override
  String get btnPasteLink => 'Paste link';

  @override
  String get btnScanQR => 'Scan QR';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageIntro =>
      'Choose how the app speaks to you, and which content language(s) to show.';

  @override
  String get languageSectionApp => 'APP LANGUAGE';

  @override
  String get languageSectionContent => 'SHOW CONTENT IN';

  @override
  String get languageOptionEnglish => 'English';

  @override
  String get languageOptionIndonesian => 'Bahasa Indonesia';

  @override
  String get languageOptionBilingual => 'Bilingual content';

  @override
  String get languageAboutLabel => 'About translation: ';

  @override
  String get languageAboutBody =>
      'Pelita can translate any sermon for reading. Translations aren\'t stored — they\'re regenerated each view. Original is always shown alongside.';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutVersionLine => 'VERSION 1.0.3 · BUILD 247';

  @override
  String get aboutTagline =>
      'Pelita means \"oil lamp.\" A quiet, free, ad-free tool for the people who lead worship.';

  @override
  String get aboutLinkTerms => 'Terms of Service';

  @override
  String get aboutLinkPrivacy => 'Privacy Policy';

  @override
  String get aboutLinkAcknowledgements => 'Acknowledgements';

  @override
  String get aboutLinkTour => 'Show the welcome tour again';

  @override
  String get aboutLinkSupport => 'Support email';

  @override
  String get aboutFooter => 'MADE BY A SMALL TEAM IN JAKARTA AND ELSEWHERE.';

  @override
  String get homeSearchHint => 'Search themes, sermons, games...';

  @override
  String get homeContinueWorking => 'CONTINUE WORKING';

  @override
  String get homeFeaturedThisWeek => 'FEATURED THIS WEEK';

  @override
  String get homeCuratedByTeam => 'Curated by the team';

  @override
  String get homeBrowse => 'BROWSE';

  @override
  String get homeSermons => 'Sermons';

  @override
  String get homeGames => 'Games';

  @override
  String get homeSongs => 'Songs';

  @override
  String homeThisWeekCount(int count) {
    return '$count this week';
  }

  @override
  String get homeFromPeopleYouFollow => 'From people you follow';

  @override
  String get seeAll => 'See all';

  @override
  String homeFeaturedWeekOf(String date) {
    return 'FEATURED · WEEK OF $date';
  }

  @override
  String get exploreSeries => 'Explore series';

  @override
  String get homeTrending => 'TRENDING';

  @override
  String get homeWhatLeadersAreUsing => 'What leaders are using';

  @override
  String get homeExploreByTheme => 'EXPLORE BY THEME';

  @override
  String get homePlanShareContribute => 'Plan, share, contribute';

  @override
  String get homeSignInPrompt =>
      'Sign in to favorite content, build service plans, and follow authors.';

  @override
  String get recent => 'RECENT';

  @override
  String get suggestedThemes => 'SUGGESTED THEMES';

  @override
  String get search => 'Search';

  @override
  String get cancel => 'Cancel';

  @override
  String resultsCount(int count) {
    return '$count RESULTS';
  }

  @override
  String get mostUpvoted => 'Most upvoted';

  @override
  String get sermonsTitle => 'Sermons';

  @override
  String publishedThisWeek(int count) {
    return '$count published this week';
  }

  @override
  String get follow => 'Follow';

  @override
  String get favorite => 'Favorite';

  @override
  String get addToPlan => 'Add to plan';

  @override
  String get outline => 'OUTLINE';

  @override
  String get howToPlay => 'HOW TO PLAY';

  @override
  String get variation => 'VARIATION';

  @override
  String get groupSize => 'Group size';

  @override
  String get time => 'Time';

  @override
  String get energy => 'Energy';

  @override
  String get materials => 'Materials';

  @override
  String songEyebrow(Object len, Object mood) {
    return 'SONG · $len · $mood';
  }

  @override
  String get suggestedMedley => 'SUGGESTED MEDLEY';

  @override
  String publishedCount(int count) {
    return 'Published · $count';
  }

  @override
  String sundayInDays(int count) {
    return 'Sunday in $count days';
  }

  @override
  String upcomingCount(int count) {
    return 'Upcoming · $count';
  }

  @override
  String sharedCount(int count) {
    return 'Shared · $count';
  }

  @override
  String pastCount(int count) {
    return 'Past · $count';
  }

  @override
  String get recurringTemplate => 'RECURRING TEMPLATE';

  @override
  String get newPlan => 'New plan';

  @override
  String stepXOfY(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get newPlanIntro =>
      'Tell us what this service is for. Pelita will draft a starter plan — you stay in control.';

  @override
  String get when => 'WHEN';

  @override
  String get date => 'Date';

  @override
  String get start => 'Start';

  @override
  String get themeOrSermonTopic => 'THEME OR SERMON TOPIC';

  @override
  String themesDetected(int count) {
    return '$count THEMES DETECTED';
  }

  @override
  String get audience => 'AUDIENCE';

  @override
  String get length => 'LENGTH';

  @override
  String get includeSection => 'INCLUDE';

  @override
  String get opening => 'Opening';

  @override
  String get song => 'Song';

  @override
  String get sermon => 'Sermon';

  @override
  String get game => 'Game';

  @override
  String get communion => 'Communion';

  @override
  String get closingPrayer => 'Closing prayer';

  @override
  String get language => 'LANGUAGE';

  @override
  String get startBlank => 'Start blank';

  @override
  String get draftWithPelita => 'Draft with Pelita';

  @override
  String get draftingYourService => 'Drafting your service...';

  @override
  String get draftingExplanation =>
      'This usually takes 10-15 seconds. You\'ll be able to swap anything Pelita picks.';

  @override
  String get readingYourTheme => 'Reading your theme';

  @override
  String get choosingServiceShape => 'Choosing service shape';

  @override
  String get matchingContent => 'Matching content from the library';

  @override
  String get balancingTone => 'Balancing tone and pacing';

  @override
  String get composingRationale => 'Composing rationale';

  @override
  String get pelitasDraft => 'PELITA\'S DRAFT';

  @override
  String get whyThesePicks => 'Why these picks';

  @override
  String get editRegenerateOrSwap =>
      'Edit, regenerate, or swap anything below.';

  @override
  String get regenerate => 'Regenerate';

  @override
  String get tellPelitaWhatToChange => 'Tell Pelita what to change';

  @override
  String get openingSong => 'Opening song';

  @override
  String get groupGame => 'Group game';

  @override
  String get prayer => 'Prayer';

  @override
  String get pinned => 'Pinned';

  @override
  String get swap => 'Swap';

  @override
  String get addElement => 'Add element';

  @override
  String get discard => 'Discard';

  @override
  String get keepAndOpen => 'Keep & open';

  @override
  String swapElementN(int n) {
    return 'SWAP ELEMENT · $n';
  }

  @override
  String get pickAGame => 'Pick a different game';

  @override
  String currently(Object item) {
    return 'Currently: $item';
  }

  @override
  String get runSheet => 'RUN SHEET';

  @override
  String get preview => 'Preview';

  @override
  String get finalize => 'Finalize';

  @override
  String get add => 'Add';

  @override
  String get askPelita => 'Ask Pelita';

  @override
  String get reorder => 'Reorder';

  @override
  String get saved => 'Saved';

  @override
  String savedAgo(Object time) {
    return 'Saved $time ago';
  }

  @override
  String collaborators(int count) {
    return '$count collaborators';
  }

  @override
  String get editElement => 'Edit element';

  @override
  String get speakerNotes => 'SPEAKER NOTES';

  @override
  String get linkedSermon => 'LINKED SERMON';

  @override
  String get change => 'Change';

  @override
  String get lengthInService => 'LENGTH IN SERVICE';

  @override
  String target(Object time) {
    return 'Target: $time';
  }

  @override
  String get privateNotes => 'Private notes';

  @override
  String get privateNotesSub =>
      'Only collaborators on this plan can see these.';

  @override
  String get dragToReorder => 'Drag to reorder. Pelita will recompute timings.';

  @override
  String get shareThisPlan => 'Share this plan';

  @override
  String get sharePlanSub => 'Invite collaborators or copy a read-only link.';

  @override
  String get editor => 'Editor';

  @override
  String get viewer => 'Viewer';

  @override
  String get editorDesc => 'Can edit anything';

  @override
  String get viewerDesc => 'Read-only';

  @override
  String get alreadyOnPlan => 'ALREADY ON THIS PLAN';

  @override
  String get addByEmail => 'Add by email...';

  @override
  String get copy => 'Copy';

  @override
  String get sendInvite => 'Send invite';

  @override
  String get finalizePlan => 'Finalize plan';

  @override
  String get lastCheck => 'Last check before Sunday';

  @override
  String get readyToFinalize => 'Ready to finalize';

  @override
  String readyToFinalizeSub(int count, Object dur) {
    return '$count elements · $dur · all assigned';
  }

  @override
  String get whatThisWillDo => 'WHAT THIS WILL DO';

  @override
  String get pelitasLastLook => 'Pelita\'s last look';

  @override
  String get twoSmallThings => 'Two small things to consider.';

  @override
  String get remindCollaborators => 'Remind collaborators';

  @override
  String get keepEditing => 'Keep editing';

  @override
  String get exit => 'Exit';

  @override
  String live(int current, int total) {
    return 'LIVE · ELEMENT $current OF $total';
  }

  @override
  String get timeInElement => 'TIME IN ELEMENT';

  @override
  String get cues => 'CUES';

  @override
  String get livePause => 'Pause';

  @override
  String get liveResume => 'Resume';

  @override
  String liveNext(Object title) {
    return 'Next: $title';
  }

  @override
  String get liveEndOfPlan => 'Wrap up';

  @override
  String liveNextAt(Object time) {
    return 'NEXT AT $time';
  }

  @override
  String liveTypeDur(Object type, Object dur) {
    return '$type · $dur';
  }

  @override
  String get liveCueSong =>
      'Lead the room in. Watch the key and tempo. Hold the last line.';

  @override
  String get liveCueGame =>
      'Set out materials. Read the prompt aloud once. Keep an eye on the time.';

  @override
  String get liveCueSermon =>
      'Breathe. Open with the scripture. Land the close on time.';

  @override
  String get liveCuePrayer =>
      'Slow your tempo. Let silence sit between phrases.';

  @override
  String get liveNoPlan => 'No plan loaded';

  @override
  String get liveNoPlanSub => 'Build a plan first, then go live.';

  @override
  String get liveBackToPlans => 'Back to plans';

  @override
  String get onboardSkip => 'Skip';

  @override
  String get onboardContinue => 'Continue';

  @override
  String get onboardGetStarted => 'Get started';

  @override
  String get onboardSignInLater => 'You can sign in later — browsing is free.';

  @override
  String get onboard1Hint => 'A lamp to your feet';

  @override
  String get onboard1Title =>
      'Browse sermons, games, and songs from churches around the world.';

  @override
  String get onboard1Sub =>
      'A growing, human-authored library — quietly assisted by AI, always claimed by people.';

  @override
  String get onboard2Hint => 'Service builder';

  @override
  String get onboard2Title => 'Plan a whole service in minutes.';

  @override
  String get onboard2Sub =>
      'Set a theme. Pelita suggests songs, games, and sermon outlines that all reinforce it.';

  @override
  String get onboard2RowWelcome => 'Welcome';

  @override
  String get onboard2RowWorship => 'Worship · 3 songs';

  @override
  String get onboard2RowSermon => 'Sermon · 15m';

  @override
  String get onboard2RowResponse => 'Response';

  @override
  String get onboard2RowClosing => 'Closing';

  @override
  String get onboard3Hint => 'Pelita helps. You decide.';

  @override
  String get onboard3Title => 'AI drafts. You take responsibility.';

  @override
  String get onboard3Sub =>
      'Pelita drafts outlines, suggests songs, balances pacing — every word that goes out is claimed and edited by a human.';

  @override
  String get onboard3Suggests => 'PELITA SUGGESTS';

  @override
  String get onboard3Quote =>
      'Opening with a quiet song lowers the room\'s pulse before the sermon…';

  @override
  String get onboard3Edit => 'Edit';

  @override
  String get onboard3Regen => 'Regenerate';

  @override
  String get postSignupEyebrow => '4 QUICK THINGS';

  @override
  String postSignupWelcome(Object name) {
    return 'Welcome, $name';
  }

  @override
  String get postSignupTitle => 'You\'re set up.\nHere\'s what\'s inside.';

  @override
  String get postSignupCard1Title => 'Your library';

  @override
  String get postSignupCard1Sub =>
      'Drafts, published work, and pieces shared with you.';

  @override
  String get postSignupCard2Title => 'Service builder';

  @override
  String get postSignupCard2Sub =>
      'Type a theme — Pelita drafts a starting plan.';

  @override
  String get postSignupCard3Title => 'Sharing with your team';

  @override
  String get postSignupCard3Sub => 'A link is enough. No app required.';

  @override
  String get postSignupCard4Title => 'Your author profile';

  @override
  String get postSignupCard4Sub => 'Where your work lives over time.';

  @override
  String get postSignupPlanFirst => 'Plan my first service';

  @override
  String get postSignupBrowseInstead => 'Browse the library instead';

  @override
  String draftsAndPublished(int drafts, int published) {
    return '$drafts drafts · $published published';
  }

  @override
  String allCount(int count) {
    return 'All · $count';
  }

  @override
  String get drafts => 'DRAFTS';

  @override
  String inReviewN(int n) {
    return 'IN REVIEW · $n';
  }

  @override
  String get published => 'PUBLISHED';

  @override
  String get sortMostUpvoted => 'Sort: most upvoted';

  @override
  String get whatAreYouPublishing => 'What are you publishing?';

  @override
  String get pickAType => 'Pick a type — you can change your mind.';

  @override
  String get sermonDesc => 'Notes, outline, or a full manuscript';

  @override
  String get gameDesc => 'Group activity with rules and a debrief';

  @override
  String get songDesc => 'Title, metadata, and links to lyrics';

  @override
  String get prayerDesc => 'A written prayer or liturgy';

  @override
  String get step1Of4 => 'STEP 1 OF 4';

  @override
  String get howDoYouWantToStart => 'How do you want to start?';

  @override
  String get youAlwaysOwnFinalText =>
      'You always own the final text. Pelita drafts; you decide.';

  @override
  String get draftWithPelitaDesc =>
      'Give a theme and outline preferences. Get a starting draft in 20 seconds.';

  @override
  String get writeItMyself => 'Write it myself';

  @override
  String get writeItMyselfDesc => 'Empty page. Plain editor.';

  @override
  String get recordAndTranscribe => 'Record + transcribe';

  @override
  String get recordAndTranscribeDesc =>
      'Talk through your sermon, get a clean transcript to edit.';

  @override
  String get importFromFile => 'Import from a file';

  @override
  String get importFromFileDesc => 'Paste, or pick a .docx or .md.';

  @override
  String get continueBtn => 'Continue';

  @override
  String get saveDraft => 'Save draft';

  @override
  String get step2Of4AIDraft => 'STEP 2 OF 4 · AI DRAFT';

  @override
  String get tellPelitaWhatToPreach =>
      'Tell Pelita what you\'re going to preach.';

  @override
  String get tone => 'TONE';

  @override
  String get structure => 'STRUCTURE';

  @override
  String get headsUp => 'Heads up';

  @override
  String get pelitasRoleHere => 'Pelita\'s role here';

  @override
  String get pelitaDraftDisclaimer =>
      'Pelita drafts a starting point — it\'s not the finished sermon. You\'ll review and edit before publishing. Original work helps the community more than AI text.';

  @override
  String get draftAStartingPoint => 'Draft a starting point';

  @override
  String sermonDraftEyebrow(Object words, Object len) {
    return 'SERMON · DRAFT · $words WORDS · $len';
  }

  @override
  String get pelitaRewrite => 'PELITA REWRITE';

  @override
  String get simpler => 'Simpler';

  @override
  String get warmer => 'Warmer';

  @override
  String get inBahasa => 'In Bahasa';

  @override
  String get addScripture => 'Add scripture';

  @override
  String get voiceModeRecording => 'VOICE MODE · RECORDING';

  @override
  String get imListening => 'I\'m listening';

  @override
  String get liveTranscript => 'LIVE TRANSCRIPT';

  @override
  String get done => 'Done';

  @override
  String get edit => 'Edit';

  @override
  String get publish => 'Publish';

  @override
  String get readyToPublish => 'READY TO PUBLISH';

  @override
  String get oneFlagLightReview => 'ONE FLAG · LIGHT REVIEW';

  @override
  String get publishTab => 'Publish';

  @override
  String get newGame => 'New game';

  @override
  String get newSong => 'New song';

  @override
  String get howToPlaySection => 'HOW TO PLAY';

  @override
  String get addStep => 'Add step';

  @override
  String get debriefPrompt => 'DEBRIEF PROMPT';

  @override
  String get externalLinks => 'EXTERNAL LINKS';

  @override
  String get themes => 'THEMES';

  @override
  String get addTheme => 'Add theme';

  @override
  String autoSavedAgo(Object time) {
    return 'AUTO-SAVED · $time AGO';
  }

  @override
  String get dictate => 'Dictate';

  @override
  String get tidyWithPelita => 'Tidy with Pelita';

  @override
  String get pelitaNote => 'Pelita note: ';

  @override
  String get addToSelectedPlan => 'Add to selected plan';

  @override
  String get addToAPlan => 'Add to a plan';

  @override
  String get reportThisContent => 'Report this content';

  @override
  String get reportSub => 'What\'s the concern? We\'ll review.';

  @override
  String get submitReport => 'Submit report';

  @override
  String get insert30sSilence => 'Insert 30s silence';

  @override
  String get beforeClosingPrayer => ' · before closing prayer';

  @override
  String elementXOfY(int x, Object type, Object time) {
    return 'ELEMENT $x · $type · $time';
  }

  @override
  String get viewParagraph => 'View paragraph';

  @override
  String get rewrite => 'Rewrite';

  @override
  String get addCitation => 'Add citation';

  @override
  String get markAsAiAssisted => 'Mark this as ';

  @override
  String get markAsAiAssistedLabel => 'AI-assisted';

  @override
  String get markAsAiAssistedSub =>
      '. Readers will see a small label. (Honesty builds trust.)';

  @override
  String get visibility => 'Visibility';

  @override
  String get license => 'License';

  @override
  String get coAuthors => 'Co-authors';

  @override
  String draftSavableDate(Object date) {
    return 'DRAFT · $date';
  }

  @override
  String elementsPartial(int count, Object dur, int missing) {
    return '$count elements · ~$dur · $missing still need content';
  }

  @override
  String get aiComposingService => 'Composing your service…';

  @override
  String get a11yBack => 'Back';

  @override
  String get a11yClose => 'Close';

  @override
  String get a11yMore => 'More options';

  @override
  String get a11ySearch => 'Search';

  @override
  String get a11yNotifications => 'Notifications';

  @override
  String get signInToContinue => 'Sign in to continue';

  @override
  String get signInBenefits =>
      'Browsing is always free. Sign in to favorite, plan services, follow authors, and contribute.';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get signInTerms =>
      'By continuing you agree to our Terms and Privacy Policy.';

  @override
  String get signingIn => 'Signing in…';

  @override
  String get signInGatedSave => 'Sign in to save and plan with this content.';

  @override
  String get anonFeaturedTitle =>
      'The smallness of mercy, the bigness of grace';

  @override
  String get anonFeaturedSub =>
      'A 5-week series on the parables — sermons, songs, and one game.';

  @override
  String get anonHeroQuestion => 'Find something to share\nthis Sunday.';

  @override
  String get demoSampleTheme => 'Hope in the storm';

  @override
  String get proposalDateLine => 'Sun May 17 · 9 AM';

  @override
  String get proposalDur => '~28 min';

  @override
  String get proposalRationale =>
      'For a 30-minute service on this theme, I opened with a quiet song to lower the room\'s pulse, then a short game that puts small worries in the group\'s hands — a tactile lead-in to a sermon about being held. The closing prayer mirrors the song\'s key.';

  @override
  String get pickAReplacement => 'Pick a replacement';

  @override
  String get swappedBadge => 'Swapped';

  @override
  String get swapCurrentLabel => 'Currently';

  @override
  String get noAlternatives => 'No alternatives available.';

  @override
  String get claimAuthorshipTitle => 'Claim authorship';

  @override
  String get claimAuthorshipEyebrow => 'BEFORE YOU FINALIZE';

  @override
  String get claimAuthorshipBody1 =>
      'Pelita drafted parts of this service. You reviewed, edited, and now you take responsibility for what your community will hear.';

  @override
  String get claimAuthorshipBody2 =>
      'AI-assisted badges stay visible on the published plan. Honesty builds trust.';

  @override
  String claimAuthorshipAiCount(int count) {
    return '$count AI-assisted elements in this plan';
  }

  @override
  String get iTakeResponsibility => 'I take responsibility';

  @override
  String get backToEdit => 'Back to edit';

  @override
  String get planPublishedSnack => 'Plan finalized. Ready for Sunday.';

  @override
  String get publishing => 'Publishing…';
}
