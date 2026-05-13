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
