import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'Pelita'**
  String get appTitle;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabPlans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get tabPlans;

  /// No description provided for @tabPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get tabPublish;

  /// No description provided for @tabAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get tabAccount;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @accountMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since 2024'**
  String get accountMemberSince;

  /// No description provided for @accountSectionLibrary.
  ///
  /// In en, this message translates to:
  /// **'YOUR LIBRARY'**
  String get accountSectionLibrary;

  /// No description provided for @accountSectionPelita.
  ///
  /// In en, this message translates to:
  /// **'PELITA'**
  String get accountSectionPelita;

  /// No description provided for @accountSectionSettings.
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get accountSectionSettings;

  /// No description provided for @accountFooter.
  ///
  /// In en, this message translates to:
  /// **'PELITA · V1.0.3 · MADE WITH CARE'**
  String get accountFooter;

  /// No description provided for @accountStatPublished.
  ///
  /// In en, this message translates to:
  /// **'published'**
  String get accountStatPublished;

  /// No description provided for @accountStatFollowers.
  ///
  /// In en, this message translates to:
  /// **'followers'**
  String get accountStatFollowers;

  /// No description provided for @accountStatUps.
  ///
  /// In en, this message translates to:
  /// **'ups'**
  String get accountStatUps;

  /// No description provided for @accountChurchRole.
  ///
  /// In en, this message translates to:
  /// **'Gereja Anugerah · Worship leader'**
  String get accountChurchRole;

  /// No description provided for @rowFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get rowFavorites;

  /// No description provided for @rowFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get rowFollowing;

  /// No description provided for @rowTeams.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get rowTeams;

  /// No description provided for @rowNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get rowNotifications;

  /// No description provided for @rowContribute.
  ///
  /// In en, this message translates to:
  /// **'Contribute'**
  String get rowContribute;

  /// No description provided for @rowTransparency.
  ///
  /// In en, this message translates to:
  /// **'Transparency'**
  String get rowTransparency;

  /// No description provided for @rowAIUsage.
  ///
  /// In en, this message translates to:
  /// **'AI usage'**
  String get rowAIUsage;

  /// No description provided for @rowLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get rowLanguage;

  /// No description provided for @rowPrivacyData.
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get rowPrivacyData;

  /// No description provided for @rowSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get rowSignOut;

  /// No description provided for @valueNotificationsNew.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String valueNotificationsNew(int count);

  /// No description provided for @valueContributeMonthly.
  ///
  /// In en, this message translates to:
  /// **'\$25/mo'**
  String get valueContributeMonthly;

  /// No description provided for @valueYearInReview.
  ///
  /// In en, this message translates to:
  /// **'Year in review'**
  String get valueYearInReview;

  /// No description provided for @valueAIUsageThisMonth.
  ///
  /// In en, this message translates to:
  /// **'12 / 30 this mo'**
  String get valueAIUsageThisMonth;

  /// No description provided for @valueLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get valueLanguageEnglish;

  /// No description provided for @valueLanguageIndonesian.
  ///
  /// In en, this message translates to:
  /// **'Bahasa Indonesia'**
  String get valueLanguageIndonesian;

  /// No description provided for @valueNotificationsOnCount.
  ///
  /// In en, this message translates to:
  /// **'4 of 8 on'**
  String get valueNotificationsOnCount;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfileTitle;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @fieldDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get fieldDisplayName;

  /// No description provided for @fieldBio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get fieldBio;

  /// No description provided for @fieldChurch.
  ///
  /// In en, this message translates to:
  /// **'Church / affiliation'**
  String get fieldChurch;

  /// No description provided for @fieldRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get fieldRole;

  /// No description provided for @fieldLanguagesWriteIn.
  ///
  /// In en, this message translates to:
  /// **'Languages I write in'**
  String get fieldLanguagesWriteIn;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsSectionGeneral;

  /// No description provided for @settingsSectionAI.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get settingsSectionAI;

  /// No description provided for @settingsSectionNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsSectionNotifications;

  /// No description provided for @settingsSectionPrivacyData.
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get settingsSectionPrivacyData;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsDefaultPlanLength.
  ///
  /// In en, this message translates to:
  /// **'Default plan length'**
  String get settingsDefaultPlanLength;

  /// No description provided for @valueMatchSystem.
  ///
  /// In en, this message translates to:
  /// **'Match system'**
  String get valueMatchSystem;

  /// No description provided for @valueMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String valueMinutes(int n);

  /// No description provided for @settingsAIUsageMonth.
  ///
  /// In en, this message translates to:
  /// **'AI usage this month'**
  String get settingsAIUsageMonth;

  /// No description provided for @settingsShowAILabels.
  ///
  /// In en, this message translates to:
  /// **'Show AI labels'**
  String get settingsShowAILabels;

  /// No description provided for @settingsAutoScreen.
  ///
  /// In en, this message translates to:
  /// **'Auto-screen on publish'**
  String get settingsAutoScreen;

  /// No description provided for @valueOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get valueOn;

  /// No description provided for @valueOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get valueOff;

  /// No description provided for @valueYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get valueYes;

  /// No description provided for @valueNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get valueNo;

  /// No description provided for @valueAIUsageRatio.
  ///
  /// In en, this message translates to:
  /// **'12 / 30'**
  String get valueAIUsageRatio;

  /// No description provided for @settingsServiceReminders.
  ///
  /// In en, this message translates to:
  /// **'Service reminders'**
  String get settingsServiceReminders;

  /// No description provided for @settingsCommentsShared.
  ///
  /// In en, this message translates to:
  /// **'Comments on shared plans'**
  String get settingsCommentsShared;

  /// No description provided for @settingsNewFromFollow.
  ///
  /// In en, this message translates to:
  /// **'New from people you follow'**
  String get settingsNewFromFollow;

  /// No description provided for @settingsPelitaNews.
  ///
  /// In en, this message translates to:
  /// **'Pelita news'**
  String get settingsPelitaNews;

  /// No description provided for @settingsShowInSearch.
  ///
  /// In en, this message translates to:
  /// **'Show me in search'**
  String get settingsShowInSearch;

  /// No description provided for @settingsExportData.
  ///
  /// In en, this message translates to:
  /// **'Export my data'**
  String get settingsExportData;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get settingsDeleteAccount;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @sectionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get sectionToday;

  /// No description provided for @sectionYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get sectionYesterday;

  /// No description provided for @sectionEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get sectionEarlier;

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTitle;

  /// No description provided for @favoritesSavedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} saved'**
  String favoritesSavedCount(int count);

  /// No description provided for @chipAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get chipAll;

  /// No description provided for @chipSermonsCount.
  ///
  /// In en, this message translates to:
  /// **'Sermons · {count}'**
  String chipSermonsCount(int count);

  /// No description provided for @chipGamesCount.
  ///
  /// In en, this message translates to:
  /// **'Games · {count}'**
  String chipGamesCount(int count);

  /// No description provided for @chipSongsCount.
  ///
  /// In en, this message translates to:
  /// **'Songs · {count}'**
  String chipSongsCount(int count);

  /// No description provided for @followingTitle.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get followingTitle;

  /// No description provided for @followingChipFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following · {count}'**
  String followingChipFollowing(int count);

  /// No description provided for @followingChipFollowers.
  ///
  /// In en, this message translates to:
  /// **'Followers · {count}'**
  String followingChipFollowers(int count);

  /// No description provided for @btnFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get btnFollowing;

  /// No description provided for @teamsTitle.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get teamsTitle;

  /// No description provided for @teamsEyebrowCount.
  ///
  /// In en, this message translates to:
  /// **'You\'re on {count} teams'**
  String teamsEyebrowCount(int count);

  /// No description provided for @btnSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get btnSettings;

  /// No description provided for @teamsJoinTitle.
  ///
  /// In en, this message translates to:
  /// **'Join with an invite link'**
  String get teamsJoinTitle;

  /// No description provided for @teamsJoinSub.
  ///
  /// In en, this message translates to:
  /// **'Paste a link someone sent you, or scan a QR code.'**
  String get teamsJoinSub;

  /// No description provided for @btnPasteLink.
  ///
  /// In en, this message translates to:
  /// **'Paste link'**
  String get btnPasteLink;

  /// No description provided for @btnScanQR.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get btnScanQR;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose how the app speaks to you, and which content language(s) to show.'**
  String get languageIntro;

  /// No description provided for @languageSectionApp.
  ///
  /// In en, this message translates to:
  /// **'APP LANGUAGE'**
  String get languageSectionApp;

  /// No description provided for @languageSectionContent.
  ///
  /// In en, this message translates to:
  /// **'SHOW CONTENT IN'**
  String get languageSectionContent;

  /// No description provided for @languageOptionEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageOptionEnglish;

  /// No description provided for @languageOptionIndonesian.
  ///
  /// In en, this message translates to:
  /// **'Bahasa Indonesia'**
  String get languageOptionIndonesian;

  /// No description provided for @languageOptionBilingual.
  ///
  /// In en, this message translates to:
  /// **'Bilingual content'**
  String get languageOptionBilingual;

  /// No description provided for @languageAboutLabel.
  ///
  /// In en, this message translates to:
  /// **'About translation: '**
  String get languageAboutLabel;

  /// No description provided for @languageAboutBody.
  ///
  /// In en, this message translates to:
  /// **'Pelita can translate any sermon for reading. Translations aren\'t stored — they\'re regenerated each view. Original is always shown alongside.'**
  String get languageAboutBody;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @aboutVersionLine.
  ///
  /// In en, this message translates to:
  /// **'VERSION 1.0.3 · BUILD 247'**
  String get aboutVersionLine;

  /// No description provided for @aboutTagline.
  ///
  /// In en, this message translates to:
  /// **'Pelita means \"oil lamp.\" A quiet, free, ad-free tool for the people who lead worship.'**
  String get aboutTagline;

  /// No description provided for @aboutLinkTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get aboutLinkTerms;

  /// No description provided for @aboutLinkPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get aboutLinkPrivacy;

  /// No description provided for @aboutLinkAcknowledgements.
  ///
  /// In en, this message translates to:
  /// **'Acknowledgements'**
  String get aboutLinkAcknowledgements;

  /// No description provided for @aboutLinkTour.
  ///
  /// In en, this message translates to:
  /// **'Show the welcome tour again'**
  String get aboutLinkTour;

  /// No description provided for @aboutLinkSupport.
  ///
  /// In en, this message translates to:
  /// **'Support email'**
  String get aboutLinkSupport;

  /// No description provided for @aboutFooter.
  ///
  /// In en, this message translates to:
  /// **'MADE BY A SMALL TEAM IN JAKARTA AND ELSEWHERE.'**
  String get aboutFooter;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search themes, sermons, games...'**
  String get homeSearchHint;

  /// No description provided for @homeContinueWorking.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE WORKING'**
  String get homeContinueWorking;

  /// No description provided for @homeFeaturedThisWeek.
  ///
  /// In en, this message translates to:
  /// **'FEATURED THIS WEEK'**
  String get homeFeaturedThisWeek;

  /// No description provided for @homeCuratedByTeam.
  ///
  /// In en, this message translates to:
  /// **'Curated by the team'**
  String get homeCuratedByTeam;

  /// No description provided for @homeBrowse.
  ///
  /// In en, this message translates to:
  /// **'BROWSE'**
  String get homeBrowse;

  /// No description provided for @homeSermons.
  ///
  /// In en, this message translates to:
  /// **'Sermons'**
  String get homeSermons;

  /// No description provided for @homeGames.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get homeGames;

  /// No description provided for @homeSongs.
  ///
  /// In en, this message translates to:
  /// **'Songs'**
  String get homeSongs;

  /// No description provided for @homeThisWeekCount.
  ///
  /// In en, this message translates to:
  /// **'{count} this week'**
  String homeThisWeekCount(int count);

  /// No description provided for @homeFromPeopleYouFollow.
  ///
  /// In en, this message translates to:
  /// **'From people you follow'**
  String get homeFromPeopleYouFollow;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @homeFeaturedWeekOf.
  ///
  /// In en, this message translates to:
  /// **'FEATURED · WEEK OF {date}'**
  String homeFeaturedWeekOf(String date);

  /// No description provided for @exploreSeries.
  ///
  /// In en, this message translates to:
  /// **'Explore series'**
  String get exploreSeries;

  /// No description provided for @homeTrending.
  ///
  /// In en, this message translates to:
  /// **'TRENDING'**
  String get homeTrending;

  /// No description provided for @homeWhatLeadersAreUsing.
  ///
  /// In en, this message translates to:
  /// **'What leaders are using'**
  String get homeWhatLeadersAreUsing;

  /// No description provided for @homeExploreByTheme.
  ///
  /// In en, this message translates to:
  /// **'EXPLORE BY THEME'**
  String get homeExploreByTheme;

  /// No description provided for @homePlanShareContribute.
  ///
  /// In en, this message translates to:
  /// **'Plan, share, contribute'**
  String get homePlanShareContribute;

  /// No description provided for @homeSignInPrompt.
  ///
  /// In en, this message translates to:
  /// **'Sign in to favorite content, build service plans, and follow authors.'**
  String get homeSignInPrompt;

  /// No description provided for @recent.
  ///
  /// In en, this message translates to:
  /// **'RECENT'**
  String get recent;

  /// No description provided for @suggestedThemes.
  ///
  /// In en, this message translates to:
  /// **'SUGGESTED THEMES'**
  String get suggestedThemes;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @resultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} RESULTS'**
  String resultsCount(int count);

  /// No description provided for @mostUpvoted.
  ///
  /// In en, this message translates to:
  /// **'Most upvoted'**
  String get mostUpvoted;

  /// No description provided for @sermonsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sermons'**
  String get sermonsTitle;

  /// No description provided for @publishedThisWeek.
  ///
  /// In en, this message translates to:
  /// **'{count} published this week'**
  String publishedThisWeek(int count);

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @addToPlan.
  ///
  /// In en, this message translates to:
  /// **'Add to plan'**
  String get addToPlan;

  /// No description provided for @outline.
  ///
  /// In en, this message translates to:
  /// **'OUTLINE'**
  String get outline;

  /// No description provided for @howToPlay.
  ///
  /// In en, this message translates to:
  /// **'HOW TO PLAY'**
  String get howToPlay;

  /// No description provided for @variation.
  ///
  /// In en, this message translates to:
  /// **'VARIATION'**
  String get variation;

  /// No description provided for @groupSize.
  ///
  /// In en, this message translates to:
  /// **'Group size'**
  String get groupSize;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @energy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get energy;

  /// No description provided for @materials.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get materials;

  /// No description provided for @songEyebrow.
  ///
  /// In en, this message translates to:
  /// **'SONG · {len} · {mood}'**
  String songEyebrow(Object len, Object mood);

  /// No description provided for @suggestedMedley.
  ///
  /// In en, this message translates to:
  /// **'SUGGESTED MEDLEY'**
  String get suggestedMedley;

  /// No description provided for @publishedCount.
  ///
  /// In en, this message translates to:
  /// **'Published · {count}'**
  String publishedCount(int count);

  /// No description provided for @sundayInDays.
  ///
  /// In en, this message translates to:
  /// **'Sunday in {count} days'**
  String sundayInDays(int count);

  /// No description provided for @upcomingCount.
  ///
  /// In en, this message translates to:
  /// **'Upcoming · {count}'**
  String upcomingCount(int count);

  /// No description provided for @sharedCount.
  ///
  /// In en, this message translates to:
  /// **'Shared · {count}'**
  String sharedCount(int count);

  /// No description provided for @pastCount.
  ///
  /// In en, this message translates to:
  /// **'Past · {count}'**
  String pastCount(int count);

  /// No description provided for @recurringTemplate.
  ///
  /// In en, this message translates to:
  /// **'RECURRING TEMPLATE'**
  String get recurringTemplate;

  /// No description provided for @newPlan.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get newPlan;

  /// No description provided for @stepXOfY.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String stepXOfY(int step, int total);

  /// No description provided for @newPlanIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell us what this service is for. Pelita will draft a starter plan — you stay in control.'**
  String get newPlanIntro;

  /// No description provided for @when.
  ///
  /// In en, this message translates to:
  /// **'WHEN'**
  String get when;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @themeOrSermonTopic.
  ///
  /// In en, this message translates to:
  /// **'THEME OR SERMON TOPIC'**
  String get themeOrSermonTopic;

  /// No description provided for @themesDetected.
  ///
  /// In en, this message translates to:
  /// **'{count} THEMES DETECTED'**
  String themesDetected(int count);

  /// No description provided for @audience.
  ///
  /// In en, this message translates to:
  /// **'AUDIENCE'**
  String get audience;

  /// No description provided for @length.
  ///
  /// In en, this message translates to:
  /// **'LENGTH'**
  String get length;

  /// No description provided for @includeSection.
  ///
  /// In en, this message translates to:
  /// **'INCLUDE'**
  String get includeSection;

  /// No description provided for @opening.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get opening;

  /// No description provided for @song.
  ///
  /// In en, this message translates to:
  /// **'Song'**
  String get song;

  /// No description provided for @sermon.
  ///
  /// In en, this message translates to:
  /// **'Sermon'**
  String get sermon;

  /// No description provided for @game.
  ///
  /// In en, this message translates to:
  /// **'Game'**
  String get game;

  /// No description provided for @communion.
  ///
  /// In en, this message translates to:
  /// **'Communion'**
  String get communion;

  /// No description provided for @closingPrayer.
  ///
  /// In en, this message translates to:
  /// **'Closing prayer'**
  String get closingPrayer;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE'**
  String get language;

  /// No description provided for @startBlank.
  ///
  /// In en, this message translates to:
  /// **'Start blank'**
  String get startBlank;

  /// No description provided for @draftWithPelita.
  ///
  /// In en, this message translates to:
  /// **'Draft with Pelita'**
  String get draftWithPelita;

  /// No description provided for @draftingYourService.
  ///
  /// In en, this message translates to:
  /// **'Drafting your service...'**
  String get draftingYourService;

  /// No description provided for @draftingExplanation.
  ///
  /// In en, this message translates to:
  /// **'This usually takes 10-15 seconds. You\'ll be able to swap anything Pelita picks.'**
  String get draftingExplanation;

  /// No description provided for @readingYourTheme.
  ///
  /// In en, this message translates to:
  /// **'Reading your theme'**
  String get readingYourTheme;

  /// No description provided for @choosingServiceShape.
  ///
  /// In en, this message translates to:
  /// **'Choosing service shape'**
  String get choosingServiceShape;

  /// No description provided for @matchingContent.
  ///
  /// In en, this message translates to:
  /// **'Matching content from the library'**
  String get matchingContent;

  /// No description provided for @balancingTone.
  ///
  /// In en, this message translates to:
  /// **'Balancing tone and pacing'**
  String get balancingTone;

  /// No description provided for @composingRationale.
  ///
  /// In en, this message translates to:
  /// **'Composing rationale'**
  String get composingRationale;

  /// No description provided for @pelitasDraft.
  ///
  /// In en, this message translates to:
  /// **'PELITA\'S DRAFT'**
  String get pelitasDraft;

  /// No description provided for @whyThesePicks.
  ///
  /// In en, this message translates to:
  /// **'Why these picks'**
  String get whyThesePicks;

  /// No description provided for @editRegenerateOrSwap.
  ///
  /// In en, this message translates to:
  /// **'Edit, regenerate, or swap anything below.'**
  String get editRegenerateOrSwap;

  /// No description provided for @regenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get regenerate;

  /// No description provided for @tellPelitaWhatToChange.
  ///
  /// In en, this message translates to:
  /// **'Tell Pelita what to change'**
  String get tellPelitaWhatToChange;

  /// No description provided for @openingSong.
  ///
  /// In en, this message translates to:
  /// **'Opening song'**
  String get openingSong;

  /// No description provided for @groupGame.
  ///
  /// In en, this message translates to:
  /// **'Group game'**
  String get groupGame;

  /// No description provided for @prayer.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get prayer;

  /// No description provided for @pinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get pinned;

  /// No description provided for @swap.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get swap;

  /// No description provided for @addElement.
  ///
  /// In en, this message translates to:
  /// **'Add element'**
  String get addElement;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @keepAndOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep & open'**
  String get keepAndOpen;

  /// No description provided for @swapElementN.
  ///
  /// In en, this message translates to:
  /// **'SWAP ELEMENT · {n}'**
  String swapElementN(int n);

  /// No description provided for @pickAGame.
  ///
  /// In en, this message translates to:
  /// **'Pick a different game'**
  String get pickAGame;

  /// No description provided for @currently.
  ///
  /// In en, this message translates to:
  /// **'Currently: {item}'**
  String currently(Object item);

  /// No description provided for @runSheet.
  ///
  /// In en, this message translates to:
  /// **'RUN SHEET'**
  String get runSheet;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @finalize.
  ///
  /// In en, this message translates to:
  /// **'Finalize'**
  String get finalize;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @askPelita.
  ///
  /// In en, this message translates to:
  /// **'Ask Pelita'**
  String get askPelita;

  /// No description provided for @reorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder'**
  String get reorder;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @savedAgo.
  ///
  /// In en, this message translates to:
  /// **'Saved {time} ago'**
  String savedAgo(Object time);

  /// No description provided for @collaborators.
  ///
  /// In en, this message translates to:
  /// **'{count} collaborators'**
  String collaborators(int count);

  /// No description provided for @editElement.
  ///
  /// In en, this message translates to:
  /// **'Edit element'**
  String get editElement;

  /// No description provided for @speakerNotes.
  ///
  /// In en, this message translates to:
  /// **'SPEAKER NOTES'**
  String get speakerNotes;

  /// No description provided for @linkedSermon.
  ///
  /// In en, this message translates to:
  /// **'LINKED SERMON'**
  String get linkedSermon;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @lengthInService.
  ///
  /// In en, this message translates to:
  /// **'LENGTH IN SERVICE'**
  String get lengthInService;

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target: {time}'**
  String target(Object time);

  /// No description provided for @privateNotes.
  ///
  /// In en, this message translates to:
  /// **'Private notes'**
  String get privateNotes;

  /// No description provided for @privateNotesSub.
  ///
  /// In en, this message translates to:
  /// **'Only collaborators on this plan can see these.'**
  String get privateNotesSub;

  /// No description provided for @dragToReorder.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder. Pelita will recompute timings.'**
  String get dragToReorder;

  /// No description provided for @shareThisPlan.
  ///
  /// In en, this message translates to:
  /// **'Share this plan'**
  String get shareThisPlan;

  /// No description provided for @sharePlanSub.
  ///
  /// In en, this message translates to:
  /// **'Invite collaborators or copy a read-only link.'**
  String get sharePlanSub;

  /// No description provided for @editor.
  ///
  /// In en, this message translates to:
  /// **'Editor'**
  String get editor;

  /// No description provided for @viewer.
  ///
  /// In en, this message translates to:
  /// **'Viewer'**
  String get viewer;

  /// No description provided for @editorDesc.
  ///
  /// In en, this message translates to:
  /// **'Can edit anything'**
  String get editorDesc;

  /// No description provided for @viewerDesc.
  ///
  /// In en, this message translates to:
  /// **'Read-only'**
  String get viewerDesc;

  /// No description provided for @alreadyOnPlan.
  ///
  /// In en, this message translates to:
  /// **'ALREADY ON THIS PLAN'**
  String get alreadyOnPlan;

  /// No description provided for @addByEmail.
  ///
  /// In en, this message translates to:
  /// **'Add by email...'**
  String get addByEmail;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @sendInvite.
  ///
  /// In en, this message translates to:
  /// **'Send invite'**
  String get sendInvite;

  /// No description provided for @finalizePlan.
  ///
  /// In en, this message translates to:
  /// **'Finalize plan'**
  String get finalizePlan;

  /// No description provided for @lastCheck.
  ///
  /// In en, this message translates to:
  /// **'Last check before Sunday'**
  String get lastCheck;

  /// No description provided for @readyToFinalize.
  ///
  /// In en, this message translates to:
  /// **'Ready to finalize'**
  String get readyToFinalize;

  /// No description provided for @readyToFinalizeSub.
  ///
  /// In en, this message translates to:
  /// **'{count} elements · {dur} · all assigned'**
  String readyToFinalizeSub(int count, Object dur);

  /// No description provided for @whatThisWillDo.
  ///
  /// In en, this message translates to:
  /// **'WHAT THIS WILL DO'**
  String get whatThisWillDo;

  /// No description provided for @pelitasLastLook.
  ///
  /// In en, this message translates to:
  /// **'Pelita\'s last look'**
  String get pelitasLastLook;

  /// No description provided for @twoSmallThings.
  ///
  /// In en, this message translates to:
  /// **'Two small things to consider.'**
  String get twoSmallThings;

  /// No description provided for @remindCollaborators.
  ///
  /// In en, this message translates to:
  /// **'Remind collaborators'**
  String get remindCollaborators;

  /// No description provided for @keepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditing;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// No description provided for @live.
  ///
  /// In en, this message translates to:
  /// **'LIVE · ELEMENT {current} OF {total}'**
  String live(int current, int total);

  /// No description provided for @timeInElement.
  ///
  /// In en, this message translates to:
  /// **'TIME IN ELEMENT'**
  String get timeInElement;

  /// No description provided for @cues.
  ///
  /// In en, this message translates to:
  /// **'CUES'**
  String get cues;

  /// No description provided for @livePause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get livePause;

  /// No description provided for @liveResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get liveResume;

  /// No description provided for @liveNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {title}'**
  String liveNext(Object title);

  /// No description provided for @liveEndOfPlan.
  ///
  /// In en, this message translates to:
  /// **'Wrap up'**
  String get liveEndOfPlan;

  /// No description provided for @liveNextAt.
  ///
  /// In en, this message translates to:
  /// **'NEXT AT {time}'**
  String liveNextAt(Object time);

  /// No description provided for @liveTypeDur.
  ///
  /// In en, this message translates to:
  /// **'{type} · {dur}'**
  String liveTypeDur(Object type, Object dur);

  /// No description provided for @liveCueSong.
  ///
  /// In en, this message translates to:
  /// **'Lead the room in. Watch the key and tempo. Hold the last line.'**
  String get liveCueSong;

  /// No description provided for @liveCueGame.
  ///
  /// In en, this message translates to:
  /// **'Set out materials. Read the prompt aloud once. Keep an eye on the time.'**
  String get liveCueGame;

  /// No description provided for @liveCueSermon.
  ///
  /// In en, this message translates to:
  /// **'Breathe. Open with the scripture. Land the close on time.'**
  String get liveCueSermon;

  /// No description provided for @liveCuePrayer.
  ///
  /// In en, this message translates to:
  /// **'Slow your tempo. Let silence sit between phrases.'**
  String get liveCuePrayer;

  /// No description provided for @liveNoPlan.
  ///
  /// In en, this message translates to:
  /// **'No plan loaded'**
  String get liveNoPlan;

  /// No description provided for @liveNoPlanSub.
  ///
  /// In en, this message translates to:
  /// **'Build a plan first, then go live.'**
  String get liveNoPlanSub;

  /// No description provided for @liveBackToPlans.
  ///
  /// In en, this message translates to:
  /// **'Back to plans'**
  String get liveBackToPlans;

  /// No description provided for @onboardSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardSkip;

  /// No description provided for @onboardContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardContinue;

  /// No description provided for @onboardGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardGetStarted;

  /// No description provided for @onboardSignInLater.
  ///
  /// In en, this message translates to:
  /// **'You can sign in later — browsing is free.'**
  String get onboardSignInLater;

  /// No description provided for @onboard1Hint.
  ///
  /// In en, this message translates to:
  /// **'A lamp to your feet'**
  String get onboard1Hint;

  /// No description provided for @onboard1Title.
  ///
  /// In en, this message translates to:
  /// **'Browse sermons, games, and songs from churches around the world.'**
  String get onboard1Title;

  /// No description provided for @onboard1Sub.
  ///
  /// In en, this message translates to:
  /// **'A growing, human-authored library — quietly assisted by AI, always claimed by people.'**
  String get onboard1Sub;

  /// No description provided for @onboard2Hint.
  ///
  /// In en, this message translates to:
  /// **'Service builder'**
  String get onboard2Hint;

  /// No description provided for @onboard2Title.
  ///
  /// In en, this message translates to:
  /// **'Plan a whole service in minutes.'**
  String get onboard2Title;

  /// No description provided for @onboard2Sub.
  ///
  /// In en, this message translates to:
  /// **'Set a theme. Pelita suggests songs, games, and sermon outlines that all reinforce it.'**
  String get onboard2Sub;

  /// No description provided for @onboard2RowWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get onboard2RowWelcome;

  /// No description provided for @onboard2RowWorship.
  ///
  /// In en, this message translates to:
  /// **'Worship · 3 songs'**
  String get onboard2RowWorship;

  /// No description provided for @onboard2RowSermon.
  ///
  /// In en, this message translates to:
  /// **'Sermon · 15m'**
  String get onboard2RowSermon;

  /// No description provided for @onboard2RowResponse.
  ///
  /// In en, this message translates to:
  /// **'Response'**
  String get onboard2RowResponse;

  /// No description provided for @onboard2RowClosing.
  ///
  /// In en, this message translates to:
  /// **'Closing'**
  String get onboard2RowClosing;

  /// No description provided for @onboard3Hint.
  ///
  /// In en, this message translates to:
  /// **'Pelita helps. You decide.'**
  String get onboard3Hint;

  /// No description provided for @onboard3Title.
  ///
  /// In en, this message translates to:
  /// **'AI drafts. You take responsibility.'**
  String get onboard3Title;

  /// No description provided for @onboard3Sub.
  ///
  /// In en, this message translates to:
  /// **'Pelita drafts outlines, suggests songs, balances pacing — every word that goes out is claimed and edited by a human.'**
  String get onboard3Sub;

  /// No description provided for @onboard3Suggests.
  ///
  /// In en, this message translates to:
  /// **'PELITA SUGGESTS'**
  String get onboard3Suggests;

  /// No description provided for @onboard3Quote.
  ///
  /// In en, this message translates to:
  /// **'Opening with a quiet song lowers the room\'s pulse before the sermon…'**
  String get onboard3Quote;

  /// No description provided for @onboard3Edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get onboard3Edit;

  /// No description provided for @onboard3Regen.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get onboard3Regen;

  /// No description provided for @postSignupEyebrow.
  ///
  /// In en, this message translates to:
  /// **'4 QUICK THINGS'**
  String get postSignupEyebrow;

  /// No description provided for @postSignupWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String postSignupWelcome(Object name);

  /// No description provided for @postSignupTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re set up.\nHere\'s what\'s inside.'**
  String get postSignupTitle;

  /// No description provided for @postSignupCard1Title.
  ///
  /// In en, this message translates to:
  /// **'Your library'**
  String get postSignupCard1Title;

  /// No description provided for @postSignupCard1Sub.
  ///
  /// In en, this message translates to:
  /// **'Drafts, published work, and pieces shared with you.'**
  String get postSignupCard1Sub;

  /// No description provided for @postSignupCard2Title.
  ///
  /// In en, this message translates to:
  /// **'Service builder'**
  String get postSignupCard2Title;

  /// No description provided for @postSignupCard2Sub.
  ///
  /// In en, this message translates to:
  /// **'Type a theme — Pelita drafts a starting plan.'**
  String get postSignupCard2Sub;

  /// No description provided for @postSignupCard3Title.
  ///
  /// In en, this message translates to:
  /// **'Sharing with your team'**
  String get postSignupCard3Title;

  /// No description provided for @postSignupCard3Sub.
  ///
  /// In en, this message translates to:
  /// **'A link is enough. No app required.'**
  String get postSignupCard3Sub;

  /// No description provided for @postSignupCard4Title.
  ///
  /// In en, this message translates to:
  /// **'Your author profile'**
  String get postSignupCard4Title;

  /// No description provided for @postSignupCard4Sub.
  ///
  /// In en, this message translates to:
  /// **'Where your work lives over time.'**
  String get postSignupCard4Sub;

  /// No description provided for @postSignupPlanFirst.
  ///
  /// In en, this message translates to:
  /// **'Plan my first service'**
  String get postSignupPlanFirst;

  /// No description provided for @postSignupBrowseInstead.
  ///
  /// In en, this message translates to:
  /// **'Browse the library instead'**
  String get postSignupBrowseInstead;

  /// No description provided for @draftsAndPublished.
  ///
  /// In en, this message translates to:
  /// **'{drafts} drafts · {published} published'**
  String draftsAndPublished(int drafts, int published);

  /// No description provided for @allCount.
  ///
  /// In en, this message translates to:
  /// **'All · {count}'**
  String allCount(int count);

  /// No description provided for @drafts.
  ///
  /// In en, this message translates to:
  /// **'DRAFTS'**
  String get drafts;

  /// No description provided for @inReviewN.
  ///
  /// In en, this message translates to:
  /// **'IN REVIEW · {n}'**
  String inReviewN(int n);

  /// No description provided for @published.
  ///
  /// In en, this message translates to:
  /// **'PUBLISHED'**
  String get published;

  /// No description provided for @sortMostUpvoted.
  ///
  /// In en, this message translates to:
  /// **'Sort: most upvoted'**
  String get sortMostUpvoted;

  /// No description provided for @whatAreYouPublishing.
  ///
  /// In en, this message translates to:
  /// **'What are you publishing?'**
  String get whatAreYouPublishing;

  /// No description provided for @pickAType.
  ///
  /// In en, this message translates to:
  /// **'Pick a type — you can change your mind.'**
  String get pickAType;

  /// No description provided for @sermonDesc.
  ///
  /// In en, this message translates to:
  /// **'Notes, outline, or a full manuscript'**
  String get sermonDesc;

  /// No description provided for @gameDesc.
  ///
  /// In en, this message translates to:
  /// **'Group activity with rules and a debrief'**
  String get gameDesc;

  /// No description provided for @songDesc.
  ///
  /// In en, this message translates to:
  /// **'Title, metadata, and links to lyrics'**
  String get songDesc;

  /// No description provided for @prayerDesc.
  ///
  /// In en, this message translates to:
  /// **'A written prayer or liturgy'**
  String get prayerDesc;

  /// No description provided for @step1Of4.
  ///
  /// In en, this message translates to:
  /// **'STEP 1 OF 4'**
  String get step1Of4;

  /// No description provided for @howDoYouWantToStart.
  ///
  /// In en, this message translates to:
  /// **'How do you want to start?'**
  String get howDoYouWantToStart;

  /// No description provided for @youAlwaysOwnFinalText.
  ///
  /// In en, this message translates to:
  /// **'You always own the final text. Pelita drafts; you decide.'**
  String get youAlwaysOwnFinalText;

  /// No description provided for @draftWithPelitaDesc.
  ///
  /// In en, this message translates to:
  /// **'Give a theme and outline preferences. Get a starting draft in 20 seconds.'**
  String get draftWithPelitaDesc;

  /// No description provided for @writeItMyself.
  ///
  /// In en, this message translates to:
  /// **'Write it myself'**
  String get writeItMyself;

  /// No description provided for @writeItMyselfDesc.
  ///
  /// In en, this message translates to:
  /// **'Empty page. Plain editor.'**
  String get writeItMyselfDesc;

  /// No description provided for @recordAndTranscribe.
  ///
  /// In en, this message translates to:
  /// **'Record + transcribe'**
  String get recordAndTranscribe;

  /// No description provided for @recordAndTranscribeDesc.
  ///
  /// In en, this message translates to:
  /// **'Talk through your sermon, get a clean transcript to edit.'**
  String get recordAndTranscribeDesc;

  /// No description provided for @importFromFile.
  ///
  /// In en, this message translates to:
  /// **'Import from a file'**
  String get importFromFile;

  /// No description provided for @importFromFileDesc.
  ///
  /// In en, this message translates to:
  /// **'Paste, or pick a .docx or .md.'**
  String get importFromFileDesc;

  /// No description provided for @continueBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueBtn;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get saveDraft;

  /// No description provided for @step2Of4AIDraft.
  ///
  /// In en, this message translates to:
  /// **'STEP 2 OF 4 · AI DRAFT'**
  String get step2Of4AIDraft;

  /// No description provided for @tellPelitaWhatToPreach.
  ///
  /// In en, this message translates to:
  /// **'Tell Pelita what you\'re going to preach.'**
  String get tellPelitaWhatToPreach;

  /// No description provided for @tone.
  ///
  /// In en, this message translates to:
  /// **'TONE'**
  String get tone;

  /// No description provided for @structure.
  ///
  /// In en, this message translates to:
  /// **'STRUCTURE'**
  String get structure;

  /// No description provided for @headsUp.
  ///
  /// In en, this message translates to:
  /// **'Heads up'**
  String get headsUp;

  /// No description provided for @pelitasRoleHere.
  ///
  /// In en, this message translates to:
  /// **'Pelita\'s role here'**
  String get pelitasRoleHere;

  /// No description provided for @pelitaDraftDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Pelita drafts a starting point — it\'s not the finished sermon. You\'ll review and edit before publishing. Original work helps the community more than AI text.'**
  String get pelitaDraftDisclaimer;

  /// No description provided for @draftAStartingPoint.
  ///
  /// In en, this message translates to:
  /// **'Draft a starting point'**
  String get draftAStartingPoint;

  /// No description provided for @sermonDraftEyebrow.
  ///
  /// In en, this message translates to:
  /// **'SERMON · DRAFT · {words} WORDS · {len}'**
  String sermonDraftEyebrow(Object words, Object len);

  /// No description provided for @pelitaRewrite.
  ///
  /// In en, this message translates to:
  /// **'PELITA REWRITE'**
  String get pelitaRewrite;

  /// No description provided for @simpler.
  ///
  /// In en, this message translates to:
  /// **'Simpler'**
  String get simpler;

  /// No description provided for @warmer.
  ///
  /// In en, this message translates to:
  /// **'Warmer'**
  String get warmer;

  /// No description provided for @inBahasa.
  ///
  /// In en, this message translates to:
  /// **'In Bahasa'**
  String get inBahasa;

  /// No description provided for @addScripture.
  ///
  /// In en, this message translates to:
  /// **'Add scripture'**
  String get addScripture;

  /// No description provided for @voiceModeRecording.
  ///
  /// In en, this message translates to:
  /// **'VOICE MODE · RECORDING'**
  String get voiceModeRecording;

  /// No description provided for @imListening.
  ///
  /// In en, this message translates to:
  /// **'I\'m listening'**
  String get imListening;

  /// No description provided for @liveTranscript.
  ///
  /// In en, this message translates to:
  /// **'LIVE TRANSCRIPT'**
  String get liveTranscript;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @publish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publish;

  /// No description provided for @readyToPublish.
  ///
  /// In en, this message translates to:
  /// **'READY TO PUBLISH'**
  String get readyToPublish;

  /// No description provided for @oneFlagLightReview.
  ///
  /// In en, this message translates to:
  /// **'ONE FLAG · LIGHT REVIEW'**
  String get oneFlagLightReview;

  /// No description provided for @publishTab.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publishTab;

  /// No description provided for @newGame.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get newGame;

  /// No description provided for @newSong.
  ///
  /// In en, this message translates to:
  /// **'New song'**
  String get newSong;

  /// No description provided for @howToPlaySection.
  ///
  /// In en, this message translates to:
  /// **'HOW TO PLAY'**
  String get howToPlaySection;

  /// No description provided for @addStep.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get addStep;

  /// No description provided for @debriefPrompt.
  ///
  /// In en, this message translates to:
  /// **'DEBRIEF PROMPT'**
  String get debriefPrompt;

  /// No description provided for @externalLinks.
  ///
  /// In en, this message translates to:
  /// **'EXTERNAL LINKS'**
  String get externalLinks;

  /// No description provided for @themes.
  ///
  /// In en, this message translates to:
  /// **'THEMES'**
  String get themes;

  /// No description provided for @addTheme.
  ///
  /// In en, this message translates to:
  /// **'Add theme'**
  String get addTheme;

  /// No description provided for @autoSavedAgo.
  ///
  /// In en, this message translates to:
  /// **'AUTO-SAVED · {time} AGO'**
  String autoSavedAgo(Object time);

  /// No description provided for @dictate.
  ///
  /// In en, this message translates to:
  /// **'Dictate'**
  String get dictate;

  /// No description provided for @tidyWithPelita.
  ///
  /// In en, this message translates to:
  /// **'Tidy with Pelita'**
  String get tidyWithPelita;

  /// No description provided for @pelitaNote.
  ///
  /// In en, this message translates to:
  /// **'Pelita note: '**
  String get pelitaNote;

  /// No description provided for @addToSelectedPlan.
  ///
  /// In en, this message translates to:
  /// **'Add to selected plan'**
  String get addToSelectedPlan;

  /// No description provided for @addToAPlan.
  ///
  /// In en, this message translates to:
  /// **'Add to a plan'**
  String get addToAPlan;

  /// No description provided for @reportThisContent.
  ///
  /// In en, this message translates to:
  /// **'Report this content'**
  String get reportThisContent;

  /// No description provided for @reportSub.
  ///
  /// In en, this message translates to:
  /// **'What\'s the concern? We\'ll review.'**
  String get reportSub;

  /// No description provided for @submitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get submitReport;

  /// No description provided for @insert30sSilence.
  ///
  /// In en, this message translates to:
  /// **'Insert 30s silence'**
  String get insert30sSilence;

  /// No description provided for @beforeClosingPrayer.
  ///
  /// In en, this message translates to:
  /// **' · before closing prayer'**
  String get beforeClosingPrayer;

  /// No description provided for @elementXOfY.
  ///
  /// In en, this message translates to:
  /// **'ELEMENT {x} · {type} · {time}'**
  String elementXOfY(int x, Object type, Object time);

  /// No description provided for @viewParagraph.
  ///
  /// In en, this message translates to:
  /// **'View paragraph'**
  String get viewParagraph;

  /// No description provided for @rewrite.
  ///
  /// In en, this message translates to:
  /// **'Rewrite'**
  String get rewrite;

  /// No description provided for @addCitation.
  ///
  /// In en, this message translates to:
  /// **'Add citation'**
  String get addCitation;

  /// No description provided for @markAsAiAssisted.
  ///
  /// In en, this message translates to:
  /// **'Mark this as '**
  String get markAsAiAssisted;

  /// No description provided for @markAsAiAssistedLabel.
  ///
  /// In en, this message translates to:
  /// **'AI-assisted'**
  String get markAsAiAssistedLabel;

  /// No description provided for @markAsAiAssistedSub.
  ///
  /// In en, this message translates to:
  /// **'. Readers will see a small label. (Honesty builds trust.)'**
  String get markAsAiAssistedSub;

  /// No description provided for @visibility.
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get visibility;

  /// No description provided for @license.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get license;

  /// No description provided for @coAuthors.
  ///
  /// In en, this message translates to:
  /// **'Co-authors'**
  String get coAuthors;

  /// No description provided for @draftSavableDate.
  ///
  /// In en, this message translates to:
  /// **'DRAFT · {date}'**
  String draftSavableDate(Object date);

  /// No description provided for @elementsPartial.
  ///
  /// In en, this message translates to:
  /// **'{count} elements · ~{dur} · {missing} still need content'**
  String elementsPartial(int count, Object dur, int missing);

  /// Default label for AI thinking indicator
  ///
  /// In en, this message translates to:
  /// **'Composing your service…'**
  String get aiComposingService;

  /// Semantic label for back button
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get a11yBack;

  /// No description provided for @a11yClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get a11yClose;

  /// No description provided for @a11yMore.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get a11yMore;

  /// No description provided for @a11ySearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get a11ySearch;

  /// No description provided for @a11yNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get a11yNotifications;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get signInToContinue;

  /// No description provided for @signInBenefits.
  ///
  /// In en, this message translates to:
  /// **'Browsing is always free. Sign in to favorite, plan services, follow authors, and contribute.'**
  String get signInBenefits;

  /// No description provided for @continueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @signInTerms.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to our Terms and Privacy Policy.'**
  String get signInTerms;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get signingIn;

  /// No description provided for @signInGatedSave.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save and plan with this content.'**
  String get signInGatedSave;

  /// No description provided for @anonFeaturedTitle.
  ///
  /// In en, this message translates to:
  /// **'The smallness of mercy, the bigness of grace'**
  String get anonFeaturedTitle;

  /// No description provided for @anonFeaturedSub.
  ///
  /// In en, this message translates to:
  /// **'A 5-week series on the parables — sermons, songs, and one game.'**
  String get anonFeaturedSub;

  /// No description provided for @anonHeroQuestion.
  ///
  /// In en, this message translates to:
  /// **'Find something to share\nthis Sunday.'**
  String get anonHeroQuestion;

  /// No description provided for @demoSampleTheme.
  ///
  /// In en, this message translates to:
  /// **'Hope in the storm'**
  String get demoSampleTheme;

  /// No description provided for @proposalDateLine.
  ///
  /// In en, this message translates to:
  /// **'Sun May 17 · 9 AM'**
  String get proposalDateLine;

  /// No description provided for @proposalDur.
  ///
  /// In en, this message translates to:
  /// **'~28 min'**
  String get proposalDur;

  /// No description provided for @proposalRationale.
  ///
  /// In en, this message translates to:
  /// **'For a 30-minute service on this theme, I opened with a quiet song to lower the room\'s pulse, then a short game that puts small worries in the group\'s hands — a tactile lead-in to a sermon about being held. The closing prayer mirrors the song\'s key.'**
  String get proposalRationale;

  /// No description provided for @pickAReplacement.
  ///
  /// In en, this message translates to:
  /// **'Pick a replacement'**
  String get pickAReplacement;

  /// No description provided for @swappedBadge.
  ///
  /// In en, this message translates to:
  /// **'Swapped'**
  String get swappedBadge;

  /// No description provided for @swapCurrentLabel.
  ///
  /// In en, this message translates to:
  /// **'Currently'**
  String get swapCurrentLabel;

  /// No description provided for @noAlternatives.
  ///
  /// In en, this message translates to:
  /// **'No alternatives available.'**
  String get noAlternatives;

  /// No description provided for @claimAuthorshipTitle.
  ///
  /// In en, this message translates to:
  /// **'Claim authorship'**
  String get claimAuthorshipTitle;

  /// No description provided for @claimAuthorshipEyebrow.
  ///
  /// In en, this message translates to:
  /// **'BEFORE YOU FINALIZE'**
  String get claimAuthorshipEyebrow;

  /// No description provided for @claimAuthorshipBody1.
  ///
  /// In en, this message translates to:
  /// **'Pelita drafted parts of this service. You reviewed, edited, and now you take responsibility for what your community will hear.'**
  String get claimAuthorshipBody1;

  /// No description provided for @claimAuthorshipBody2.
  ///
  /// In en, this message translates to:
  /// **'AI-assisted badges stay visible on the published plan. Honesty builds trust.'**
  String get claimAuthorshipBody2;

  /// No description provided for @claimAuthorshipAiCount.
  ///
  /// In en, this message translates to:
  /// **'{count} AI-assisted elements in this plan'**
  String claimAuthorshipAiCount(int count);

  /// No description provided for @iTakeResponsibility.
  ///
  /// In en, this message translates to:
  /// **'I take responsibility'**
  String get iTakeResponsibility;

  /// No description provided for @backToEdit.
  ///
  /// In en, this message translates to:
  /// **'Back to edit'**
  String get backToEdit;

  /// No description provided for @planPublishedSnack.
  ///
  /// In en, this message translates to:
  /// **'Plan finalized. Ready for Sunday.'**
  String get planPublishedSnack;

  /// No description provided for @publishing.
  ///
  /// In en, this message translates to:
  /// **'Publishing…'**
  String get publishing;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
