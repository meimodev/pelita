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
}
