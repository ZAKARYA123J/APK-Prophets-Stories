import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @gems.
  ///
  /// In en, this message translates to:
  /// **'Gems'**
  String get gems;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settingsKidsMode.
  ///
  /// In en, this message translates to:
  /// **'Kids Mode'**
  String get settingsKidsMode;

  /// No description provided for @settingsKidsModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Child-friendly interface and parental lock'**
  String get settingsKidsModeDesc;

  /// No description provided for @immersiveAudio.
  ///
  /// In en, this message translates to:
  /// **'Immersive Audio'**
  String get immersiveAudio;

  /// No description provided for @immersiveAudioDesc.
  ///
  /// In en, this message translates to:
  /// **'Ambient background during reading & audio'**
  String get immersiveAudioDesc;

  /// No description provided for @cloudSync.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync'**
  String get cloudSync;

  /// No description provided for @cloudSyncDesc.
  ///
  /// In en, this message translates to:
  /// **'Sync bookmarks, notes & reading progress'**
  String get cloudSyncDesc;

  /// No description provided for @backgroundLayers.
  ///
  /// In en, this message translates to:
  /// **'Background Layers'**
  String get backgroundLayers;

  /// No description provided for @backgroundLayersDesc.
  ///
  /// In en, this message translates to:
  /// **'Customize the reading background'**
  String get backgroundLayersDesc;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @morocco.
  ///
  /// In en, this message translates to:
  /// **'Morocco'**
  String get morocco;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @passwordMask.
  ///
  /// In en, this message translates to:
  /// **'****'**
  String get passwordMask;

  /// No description provided for @appPreference.
  ///
  /// In en, this message translates to:
  /// **'App Preference'**
  String get appPreference;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get french;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get fontSize;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme Mode'**
  String get themeMode;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage your notification preferences'**
  String get notificationsDesc;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contactSupport;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @appInfo.
  ///
  /// In en, this message translates to:
  /// **'App Info'**
  String get appInfo;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @versionNumber.
  ///
  /// In en, this message translates to:
  /// **'2.10'**
  String get versionNumber;

  /// No description provided for @coins.
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get coins;

  /// No description provided for @badges.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get badges;

  /// No description provided for @aiCoins.
  ///
  /// In en, this message translates to:
  /// **'AI Coins'**
  String get aiCoins;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @levelApprenticeReader.
  ///
  /// In en, this message translates to:
  /// **'Level 2 – Apprentice Reader'**
  String get levelApprenticeReader;

  /// No description provided for @goPremium.
  ///
  /// In en, this message translates to:
  /// **'Go Premium'**
  String get goPremium;

  /// No description provided for @unlockAllFeatures.
  ///
  /// In en, this message translates to:
  /// **'Unlock all features & remove ads'**
  String get unlockAllFeatures;

  /// No description provided for @storiesRead.
  ///
  /// In en, this message translates to:
  /// **'Stories Read'**
  String get storiesRead;

  /// No description provided for @dayStreak.
  ///
  /// In en, this message translates to:
  /// **'Day Streak'**
  String get dayStreak;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @totalTime.
  ///
  /// In en, this message translates to:
  /// **'Total time'**
  String get totalTime;

  /// No description provided for @yourSpiritualRewards.
  ///
  /// In en, this message translates to:
  /// **'Your Spiritual Rewards'**
  String get yourSpiritualRewards;

  /// No description provided for @quiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quiz;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @inviteYourFriends.
  ///
  /// In en, this message translates to:
  /// **'Invite Your Friends'**
  String get inviteYourFriends;

  /// No description provided for @helpAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpAndSupport;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @gamification.
  ///
  /// In en, this message translates to:
  /// **'Gamification'**
  String get gamification;

  /// No description provided for @dua.
  ///
  /// In en, this message translates to:
  /// **'Dua'**
  String get dua;

  /// No description provided for @helloAmir.
  ///
  /// In en, this message translates to:
  /// **'Hello, Amir'**
  String get helloAmir;

  /// No description provided for @discoverAndLearn.
  ///
  /// In en, this message translates to:
  /// **'Discover and Learn'**
  String get discoverAndLearn;

  /// No description provided for @searchForStoryProphets.
  ///
  /// In en, this message translates to:
  /// **'Search for a Story, prophets..'**
  String get searchForStoryProphets;

  /// No description provided for @kidsModeFunStories.
  ///
  /// In en, this message translates to:
  /// **'Fun stories and quizzes for children'**
  String get kidsModeFunStories;

  /// No description provided for @bookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks;

  /// No description provided for @audio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get audio;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @continueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReading;

  /// No description provided for @verseOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Verse of the Day'**
  String get verseOfTheDay;

  /// No description provided for @viewFullDua.
  ///
  /// In en, this message translates to:
  /// **'View Full Dua'**
  String get viewFullDua;

  /// No description provided for @startFreeTrial.
  ///
  /// In en, this message translates to:
  /// **'Start Free Trial'**
  String get startFreeTrial;

  /// No description provided for @goPremiumUnlockAll.
  ///
  /// In en, this message translates to:
  /// **'Unlock all features'**
  String get goPremiumUnlockAll;

  /// No description provided for @notificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get notificationSettings;

  /// No description provided for @enableAllNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable All Notifications'**
  String get enableAllNotifications;

  /// No description provided for @turnOnAllNotificationTypes.
  ///
  /// In en, this message translates to:
  /// **'Turn on all notification types'**
  String get turnOnAllNotificationTypes;

  /// No description provided for @duaOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Dua of the Day'**
  String get duaOfTheDay;

  /// No description provided for @dailyInspirationalReminder.
  ///
  /// In en, this message translates to:
  /// **'Daily inspirational reminder'**
  String get dailyInspirationalReminder;

  /// No description provided for @morningReminder.
  ///
  /// In en, this message translates to:
  /// **'Morning Reminder'**
  String get morningReminder;

  /// No description provided for @eveningReminder.
  ///
  /// In en, this message translates to:
  /// **'Evening Reminder'**
  String get eveningReminder;

  /// No description provided for @reminderAt7.
  ///
  /// In en, this message translates to:
  /// **'Reminder at 7:00 AM'**
  String get reminderAt7;

  /// No description provided for @reminderAt8.
  ///
  /// In en, this message translates to:
  /// **'Reminder at 8:00 PM'**
  String get reminderAt8;

  /// No description provided for @eventsReminder.
  ///
  /// In en, this message translates to:
  /// **'Events Reminder'**
  String get eventsReminder;

  /// No description provided for @specialEventsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Special events notifications'**
  String get specialEventsNotifications;

  /// No description provided for @reminderTimes.
  ///
  /// In en, this message translates to:
  /// **'Reminder Times'**
  String get reminderTimes;

  /// No description provided for @yourSpaceQuiet.
  ///
  /// In en, this message translates to:
  /// **'Your space is quiet for now.'**
  String get yourSpaceQuiet;

  /// No description provided for @whenNewDuaReminders.
  ///
  /// In en, this message translates to:
  /// **'When new dua reminders or updates come in, you\'ll see them here.'**
  String get whenNewDuaReminders;

  /// No description provided for @shareMyProgress.
  ///
  /// In en, this message translates to:
  /// **'Share My Progress'**
  String get shareMyProgress;

  /// No description provided for @myLearningProgress.
  ///
  /// In en, this message translates to:
  /// **'My Learning Progress'**
  String get myLearningProgress;

  /// No description provided for @verses.
  ///
  /// In en, this message translates to:
  /// **'Verses'**
  String get verses;

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streak;

  /// No description provided for @quickShare.
  ///
  /// In en, this message translates to:
  /// **'Quick Share'**
  String get quickShare;

  /// No description provided for @sharedFromProphetsJourney.
  ///
  /// In en, this message translates to:
  /// **'Shared from Prophets\' Journey'**
  String get sharedFromProphetsJourney;

  /// No description provided for @filterHistory.
  ///
  /// In en, this message translates to:
  /// **'Filter History'**
  String get filterHistory;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @recentlyViewedStoriesDuas.
  ///
  /// In en, this message translates to:
  /// **'Recently viewed stories & duas'**
  String get recentlyViewedStoriesDuas;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @stories.
  ///
  /// In en, this message translates to:
  /// **'Stories'**
  String get stories;

  /// No description provided for @questions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get questions;

  /// No description provided for @ranking.
  ///
  /// In en, this message translates to:
  /// **'Ranking'**
  String get ranking;

  /// No description provided for @continueLearningToClimb.
  ///
  /// In en, this message translates to:
  /// **'Continue learning to climb the ranks'**
  String get continueLearningToClimb;

  /// No description provided for @global.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get global;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @searchForDuaa.
  ///
  /// In en, this message translates to:
  /// **'Search for Duaa..'**
  String get searchForDuaa;

  /// No description provided for @noBookmarksYet.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet'**
  String get noBookmarksYet;

  /// No description provided for @noHistoryYet.
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get noHistoryYet;

  /// No description provided for @friends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friends;

  /// No description provided for @duas.
  ///
  /// In en, this message translates to:
  /// **'Duas'**
  String get duas;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// No description provided for @newest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get newest;

  /// No description provided for @oldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get oldest;

  /// No description provided for @yourSavedSurahsAndDuas.
  ///
  /// In en, this message translates to:
  /// **'Your saved Surahs and Duas'**
  String get yourSavedSurahsAndDuas;

  /// No description provided for @aToZ.
  ///
  /// In en, this message translates to:
  /// **'A-Z'**
  String get aToZ;

  /// No description provided for @zToA.
  ///
  /// In en, this message translates to:
  /// **'Z-A'**
  String get zToA;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an Account'**
  String get createAccount;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @iAgreeToTerms.
  ///
  /// In en, this message translates to:
  /// **'I agree to the terms & conditions'**
  String get iAgreeToTerms;

  /// No description provided for @continueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as Guest'**
  String get continueAsGuest;

  /// No description provided for @alreadyHaveAccountLogin.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Login'**
  String get alreadyHaveAccountLogin;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @dontHaveAccountSignUp.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Sign up'**
  String get dontHaveAccountSignUp;

  /// No description provided for @selectContactDetailsForReset.
  ///
  /// In en, this message translates to:
  /// **'Select which contact details you would like to receive and reset your password.'**
  String get selectContactDetailsForReset;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @orLabel.
  ///
  /// In en, this message translates to:
  /// **'Or'**
  String get orLabel;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameRequired;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @validEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get validEmail;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @mustAgreeTerms.
  ///
  /// In en, this message translates to:
  /// **'You must agree to the terms & conditions'**
  String get mustAgreeTerms;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong, please try again later'**
  String get somethingWentWrong;

  /// No description provided for @pleaseEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get pleaseEnterEmail;

  /// No description provided for @passwordCantBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Password can\'t be empty'**
  String get passwordCantBeEmpty;

  /// No description provided for @incorrectEmailOrPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password'**
  String get incorrectEmailOrPassword;

  /// No description provided for @tooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many failed attempts, try again in 15 mins'**
  String get tooManyAttempts;

  /// No description provided for @cantConnectCheckInternet.
  ///
  /// In en, this message translates to:
  /// **'Can\'t connect, check your internet'**
  String get cantConnectCheckInternet;

  /// No description provided for @noAccountFoundWithEmail.
  ///
  /// In en, this message translates to:
  /// **'No account found with this email'**
  String get noAccountFoundWithEmail;

  /// No description provided for @audioStory.
  ///
  /// In en, this message translates to:
  /// **'Audio Story'**
  String get audioStory;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get nowPlaying;

  /// No description provided for @storyOfProphetYusuf.
  ///
  /// In en, this message translates to:
  /// **'Story of Prophet Yusuf'**
  String get storyOfProphetYusuf;

  /// No description provided for @storyOfProphetMusa.
  ///
  /// In en, this message translates to:
  /// **'Story of Prophet Musa'**
  String get storyOfProphetMusa;

  /// No description provided for @storyOfProphetNuh.
  ///
  /// In en, this message translates to:
  /// **'Story of Prophet Nuh'**
  String get storyOfProphetNuh;

  /// No description provided for @storyOfProphetHud.
  ///
  /// In en, this message translates to:
  /// **'Story of Prophet Hud'**
  String get storyOfProphetHud;

  /// No description provided for @storyOfProphetIsa.
  ///
  /// In en, this message translates to:
  /// **'Story of Prophet Isa'**
  String get storyOfProphetIsa;

  /// No description provided for @chapterDreamInterpretation.
  ///
  /// In en, this message translates to:
  /// **'Chapter 3: The Dream Interpretation'**
  String get chapterDreamInterpretation;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose Language'**
  String get chooseLanguage;

  /// No description provided for @downloadAudio.
  ///
  /// In en, this message translates to:
  /// **'Download Audio'**
  String get downloadAudio;

  /// No description provided for @openJournal.
  ///
  /// In en, this message translates to:
  /// **'Open Journal'**
  String get openJournal;

  /// No description provided for @downloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloads;

  /// No description provided for @yourDownloadedStories.
  ///
  /// In en, this message translates to:
  /// **'Your downloaded stories'**
  String get yourDownloadedStories;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @gbUsed.
  ///
  /// In en, this message translates to:
  /// **'{used} GB used'**
  String gbUsed(Object used);

  /// No description provided for @gbTotal.
  ///
  /// In en, this message translates to:
  /// **'{total} GB total'**
  String gbTotal(Object total);

  /// No description provided for @chaptersCountMb.
  ///
  /// In en, this message translates to:
  /// **'{count} Chapters • {size} MB'**
  String chaptersCountMb(Object count, Object size);

  /// No description provided for @downloadingPercent.
  ///
  /// In en, this message translates to:
  /// **'Downloading {percent}%'**
  String downloadingPercent(Object percent);

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloaded;

  /// No description provided for @offlineMode.
  ///
  /// In en, this message translates to:
  /// **'Offline Mode'**
  String get offlineMode;

  /// No description provided for @theStoryOfPatienceDreams.
  ///
  /// In en, this message translates to:
  /// **'The story of patience, dreams'**
  String get theStoryOfPatienceDreams;

  /// No description provided for @fatherOfProphets.
  ///
  /// In en, this message translates to:
  /// **'Father of Prophets'**
  String get fatherOfProphets;

  /// No description provided for @playAudio.
  ///
  /// In en, this message translates to:
  /// **'Play Audio'**
  String get playAudio;

  /// No description provided for @transliteration.
  ///
  /// In en, this message translates to:
  /// **'Transliteration'**
  String get transliteration;

  /// No description provided for @meaning.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get meaning;

  /// No description provided for @benefits.
  ///
  /// In en, this message translates to:
  /// **'Benefits'**
  String get benefits;

  /// No description provided for @benefitForgivenessHealth.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive dua for forgiveness and health'**
  String get benefitForgivenessHealth;

  /// No description provided for @benefitSpiritualPhysical.
  ///
  /// In en, this message translates to:
  /// **'Combines spiritual and physical well-being'**
  String get benefitSpiritualPhysical;

  /// No description provided for @benefitRecitedAnytime.
  ///
  /// In en, this message translates to:
  /// **'Can be recited anytime'**
  String get benefitRecitedAnytime;

  /// No description provided for @prophetNuhAs.
  ///
  /// In en, this message translates to:
  /// **'Prophet Nuh (AS)'**
  String get prophetNuhAs;

  /// No description provided for @prophetHudAs.
  ///
  /// In en, this message translates to:
  /// **'Prophet Hud (AS)'**
  String get prophetHudAs;

  /// No description provided for @prophetIsaAs.
  ///
  /// In en, this message translates to:
  /// **'Prophet Isa (AS)'**
  String get prophetIsaAs;

  /// No description provided for @prophetIbrahimAs.
  ///
  /// In en, this message translates to:
  /// **'Prophet Ibrahim (AS)'**
  String get prophetIbrahimAs;

  /// No description provided for @prophetMusaAs.
  ///
  /// In en, this message translates to:
  /// **'Prophet Musa (AS)'**
  String get prophetMusaAs;

  /// No description provided for @builderOfTheArk.
  ///
  /// In en, this message translates to:
  /// **'The Builder of the Ark'**
  String get builderOfTheArk;

  /// No description provided for @messengerToAd.
  ///
  /// In en, this message translates to:
  /// **'Messenger to ʿĀd'**
  String get messengerToAd;

  /// No description provided for @spiritOfAllah.
  ///
  /// In en, this message translates to:
  /// **'The Spirit of Allah'**
  String get spiritOfAllah;

  /// No description provided for @friendOfAllah.
  ///
  /// In en, this message translates to:
  /// **'The Friend of Allah'**
  String get friendOfAllah;

  /// No description provided for @chosenMessenger.
  ///
  /// In en, this message translates to:
  /// **'The Chosen Messenger'**
  String get chosenMessenger;

  /// No description provided for @duaForPatience.
  ///
  /// In en, this message translates to:
  /// **'Dua for Patience'**
  String get duaForPatience;

  /// No description provided for @duaForProtection.
  ///
  /// In en, this message translates to:
  /// **'Dua for Protection'**
  String get duaForProtection;

  /// No description provided for @fromSurahAlBaqarah.
  ///
  /// In en, this message translates to:
  /// **'From Surah Al-Baqarah'**
  String get fromSurahAlBaqarah;

  /// No description provided for @fromSurahAlFalaq.
  ///
  /// In en, this message translates to:
  /// **'From Surah Al-Falaq'**
  String get fromSurahAlFalaq;

  /// No description provided for @prophetYusufAs.
  ///
  /// In en, this message translates to:
  /// **'Prophet Yusuf (AS)'**
  String get prophetYusufAs;

  /// No description provided for @prophetYusufQuiz.
  ///
  /// In en, this message translates to:
  /// **'Prophet Yusuf Quiz'**
  String get prophetYusufQuiz;

  /// No description provided for @testYourKnowledge.
  ///
  /// In en, this message translates to:
  /// **'Test your knowledge'**
  String get testYourKnowledge;

  /// No description provided for @testYourKnowledgeAboutStory.
  ///
  /// In en, this message translates to:
  /// **'Test your knowledge about the story of Prophet Yusuf'**
  String get testYourKnowledgeAboutStory;

  /// No description provided for @quizInformation.
  ///
  /// In en, this message translates to:
  /// **'Quiz Information'**
  String get quizInformation;

  /// No description provided for @multipleChoice10.
  ///
  /// In en, this message translates to:
  /// **'10 multiple-choice questions'**
  String get multipleChoice10;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @secondsPerQuestion60.
  ///
  /// In en, this message translates to:
  /// **'60 seconds per question'**
  String get secondsPerQuestion60;

  /// No description provided for @startQuiz.
  ///
  /// In en, this message translates to:
  /// **'Start Quiz →'**
  String get startQuiz;

  /// No description provided for @nextQuestion.
  ///
  /// In en, this message translates to:
  /// **'Next Question →'**
  String get nextQuestion;

  /// No description provided for @firstProphetQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who was the first prophet Allah created?'**
  String get firstProphetQuestion;

  /// No description provided for @optionNuhAs.
  ///
  /// In en, this message translates to:
  /// **'Nuh (AS)'**
  String get optionNuhAs;

  /// No description provided for @optionAdamAs.
  ///
  /// In en, this message translates to:
  /// **'Adam (AS)'**
  String get optionAdamAs;

  /// No description provided for @optionIbrahimAs.
  ///
  /// In en, this message translates to:
  /// **'Ibrahim (AS)'**
  String get optionIbrahimAs;

  /// No description provided for @optionMusaAs.
  ///
  /// In en, this message translates to:
  /// **'Musa (AS)'**
  String get optionMusaAs;

  /// No description provided for @quizResults.
  ///
  /// In en, this message translates to:
  /// **'Quiz Results'**
  String get quizResults;

  /// No description provided for @reviewIncorrectAnswers.
  ///
  /// In en, this message translates to:
  /// **'Review Incorrect Answers'**
  String get reviewIncorrectAnswers;

  /// No description provided for @retryAllQuiz.
  ///
  /// In en, this message translates to:
  /// **'Retry All Quiz'**
  String get retryAllQuiz;

  /// No description provided for @retryWrongOnly.
  ///
  /// In en, this message translates to:
  /// **'Retry Wrong Only'**
  String get retryWrongOnly;

  /// No description provided for @notifDuaReady.
  ///
  /// In en, this message translates to:
  /// **'Your Dua of the Day is ready. Take a moment to reflect.'**
  String get notifDuaReady;

  /// No description provided for @notifContinueStory.
  ///
  /// In en, this message translates to:
  /// **'Ready to learn something inspiring today? Continue your story.'**
  String get notifContinueStory;

  /// No description provided for @notifEveningDua.
  ///
  /// In en, this message translates to:
  /// **'As the day ends, recite your evening dua for peace.'**
  String get notifEveningDua;

  /// No description provided for @notifBadgeClose.
  ///
  /// In en, this message translates to:
  /// **'You\'re close to your next badge, keep going.'**
  String get notifBadgeClose;

  /// No description provided for @time5MinAgo.
  ///
  /// In en, this message translates to:
  /// **'5 min ago'**
  String get time5MinAgo;

  /// No description provided for @time30MinAgo.
  ///
  /// In en, this message translates to:
  /// **'30 min ago'**
  String get time30MinAgo;

  /// No description provided for @time6HoursAgo.
  ///
  /// In en, this message translates to:
  /// **'6 hours ago'**
  String get time6HoursAgo;

  /// No description provided for @time9HoursAgo.
  ///
  /// In en, this message translates to:
  /// **'9 hours ago'**
  String get time9HoursAgo;

  /// No description provided for @shareAndEarnRewards.
  ///
  /// In en, this message translates to:
  /// **'Share and earn rewards'**
  String get shareAndEarnRewards;

  /// No description provided for @friendsInvited.
  ///
  /// In en, this message translates to:
  /// **'Friends Invited'**
  String get friendsInvited;

  /// No description provided for @earnedGoodDeeds.
  ///
  /// In en, this message translates to:
  /// **'Earned Good Deeds'**
  String get earnedGoodDeeds;

  /// No description provided for @howDoesItWork.
  ///
  /// In en, this message translates to:
  /// **'How does it work?'**
  String get howDoesItWork;

  /// No description provided for @shareCodeDescription.
  ///
  /// In en, this message translates to:
  /// **'Share your code with your friends. When they sign up and read their first Chapter, you earn 50 Good Deeds.'**
  String get shareCodeDescription;

  /// No description provided for @shareInviteLink.
  ///
  /// In en, this message translates to:
  /// **'Share Invite Link'**
  String get shareInviteLink;

  /// No description provided for @specialRewards.
  ///
  /// In en, this message translates to:
  /// **'Special Rewards'**
  String get specialRewards;

  /// No description provided for @bronzeBadge.
  ///
  /// In en, this message translates to:
  /// **'Bronze Badge'**
  String get bronzeBadge;

  /// No description provided for @silverBadge.
  ///
  /// In en, this message translates to:
  /// **'Silver Badge'**
  String get silverBadge;

  /// No description provided for @goldBadge.
  ///
  /// In en, this message translates to:
  /// **'Gold Badge'**
  String get goldBadge;

  /// No description provided for @refer5Friends.
  ///
  /// In en, this message translates to:
  /// **'Refer 5 friends → +100 Good Deeds'**
  String get refer5Friends;

  /// No description provided for @refer10Friends.
  ///
  /// In en, this message translates to:
  /// **'Refer 10 friends → +250 Good Deeds'**
  String get refer10Friends;

  /// No description provided for @refer20Friends.
  ///
  /// In en, this message translates to:
  /// **'Refer 20 friends → +500 Good Deeds'**
  String get refer20Friends;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @wereHereToHelp.
  ///
  /// In en, this message translates to:
  /// **'We\'re here to help. If you have questions, suggestions, or need support, reach out to us at:'**
  String get wereHereToHelp;

  /// No description provided for @emailSupport.
  ///
  /// In en, this message translates to:
  /// **'Email: support@prophetsjourney.com'**
  String get emailSupport;

  /// No description provided for @websiteUrl.
  ///
  /// In en, this message translates to:
  /// **'Website: www.prophetsjourney.com'**
  String get websiteUrl;

  /// No description provided for @weAimToRespond.
  ///
  /// In en, this message translates to:
  /// **'We aim to respond within 24–48 hours.'**
  String get weAimToRespond;

  /// No description provided for @ambientBackgroundForReading.
  ///
  /// In en, this message translates to:
  /// **'Ambient background for reading'**
  String get ambientBackgroundForReading;

  /// No description provided for @enableAmbientSounds.
  ///
  /// In en, this message translates to:
  /// **'Enable ambient sounds during reading'**
  String get enableAmbientSounds;

  /// No description provided for @ambientSounds.
  ///
  /// In en, this message translates to:
  /// **'Ambient Sounds'**
  String get ambientSounds;

  /// No description provided for @desertBreeze.
  ///
  /// In en, this message translates to:
  /// **'Desert Breeze'**
  String get desertBreeze;

  /// No description provided for @softWindSounds.
  ///
  /// In en, this message translates to:
  /// **'Soft wind sounds inspired by the desert.'**
  String get softWindSounds;

  /// No description provided for @nightWind.
  ///
  /// In en, this message translates to:
  /// **'Night Wind'**
  String get nightWind;

  /// No description provided for @peacefulNightAmbience.
  ///
  /// In en, this message translates to:
  /// **'Peaceful night ambience'**
  String get peacefulNightAmbience;

  /// No description provided for @flowingWater.
  ///
  /// In en, this message translates to:
  /// **'Flowing Water'**
  String get flowingWater;

  /// No description provided for @gentleWaterRelax.
  ///
  /// In en, this message translates to:
  /// **'Gentle water to help you relax and focus.'**
  String get gentleWaterRelax;

  /// No description provided for @campfire.
  ///
  /// In en, this message translates to:
  /// **'Campfire'**
  String get campfire;

  /// No description provided for @warmCracklingFire.
  ///
  /// In en, this message translates to:
  /// **'Warm and peaceful crackling fire sounds.'**
  String get warmCracklingFire;

  /// No description provided for @oasis.
  ///
  /// In en, this message translates to:
  /// **'Oasis'**
  String get oasis;

  /// No description provided for @calmOasisAmbience.
  ///
  /// In en, this message translates to:
  /// **'Calm oasis ambience'**
  String get calmOasisAmbience;

  /// No description provided for @syncAcrossAllDevices.
  ///
  /// In en, this message translates to:
  /// **'Sync across all devices'**
  String get syncAcrossAllDevices;

  /// No description provided for @syncStatus.
  ///
  /// In en, this message translates to:
  /// **'Sync Status'**
  String get syncStatus;

  /// No description provided for @lastSynced5MinAgo.
  ///
  /// In en, this message translates to:
  /// **'Last synced: 5 minutes ago'**
  String get lastSynced5MinAgo;

  /// No description provided for @syncSettings.
  ///
  /// In en, this message translates to:
  /// **'Sync Settings'**
  String get syncSettings;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @readingHistory.
  ///
  /// In en, this message translates to:
  /// **'Reading History'**
  String get readingHistory;

  /// No description provided for @savedVersesAndStories.
  ///
  /// In en, this message translates to:
  /// **'Saved verses & stories'**
  String get savedVersesAndStories;

  /// No description provided for @yourPersonalNotes.
  ///
  /// In en, this message translates to:
  /// **'Your personal notes'**
  String get yourPersonalNotes;

  /// No description provided for @progressAndCompletedStories.
  ///
  /// In en, this message translates to:
  /// **'Progress & completed stories'**
  String get progressAndCompletedStories;

  /// No description provided for @connectedDevices.
  ///
  /// In en, this message translates to:
  /// **'Connected Devices'**
  String get connectedDevices;

  /// No description provided for @thisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get thisDevice;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @lastActive2HoursAgo.
  ///
  /// In en, this message translates to:
  /// **'Last active 2 hours ago'**
  String get lastActive2HoursAgo;

  /// No description provided for @cloudStorage.
  ///
  /// In en, this message translates to:
  /// **'Cloud Storage'**
  String get cloudStorage;

  /// No description provided for @mbOfMbUsed.
  ///
  /// In en, this message translates to:
  /// **'{used} MB of {total} MB used'**
  String mbOfMbUsed(Object total, Object used);

  /// No description provided for @enterCurrentPasswordAndChooseNew.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password and choose a new one'**
  String get enterCurrentPasswordAndChooseNew;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get updatePassword;

  /// No description provided for @passwordUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password updated successfully'**
  String get passwordUpdatedSuccessfully;

  /// No description provided for @frequentlyAskedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get frequentlyAskedQuestions;

  /// No description provided for @faqWhatIsAppFor.
  ///
  /// In en, this message translates to:
  /// **'What is this app for?'**
  String get faqWhatIsAppFor;

  /// No description provided for @faqWhatIsAppForAnswer.
  ///
  /// In en, this message translates to:
  /// **'This app helps you learn and save duas, read stories of the prophets, take quizzes, and grow spiritually.'**
  String get faqWhatIsAppForAnswer;

  /// No description provided for @faqNeedAccount.
  ///
  /// In en, this message translates to:
  /// **'Do I need an account?'**
  String get faqNeedAccount;

  /// No description provided for @faqNeedAccountAnswer.
  ///
  /// In en, this message translates to:
  /// **'An account is required to save your progress, favorites, and streaks.'**
  String get faqNeedAccountAnswer;

  /// No description provided for @faqContentAuthentic.
  ///
  /// In en, this message translates to:
  /// **'Is the content authentic?'**
  String get faqContentAuthentic;

  /// No description provided for @faqContentAuthenticAnswer.
  ///
  /// In en, this message translates to:
  /// **'We use widely recognized Islamic sources. However, we encourage users to confirm important matters with trusted scholars.'**
  String get faqContentAuthenticAnswer;

  /// No description provided for @faqNotifications.
  ///
  /// In en, this message translates to:
  /// **'How can I turn on/off notifications?'**
  String get faqNotifications;

  /// No description provided for @faqNotificationsAnswer.
  ///
  /// In en, this message translates to:
  /// **'Go to Settings → Notifications and choose the reminders you want.'**
  String get faqNotificationsAnswer;

  /// No description provided for @faqFavoritesNotSyncing.
  ///
  /// In en, this message translates to:
  /// **'Why are my favorites not syncing?'**
  String get faqFavoritesNotSyncing;

  /// No description provided for @faqFavoritesNotSyncingAnswer.
  ///
  /// In en, this message translates to:
  /// **'Make sure you are logged in and have a stable internet connection.'**
  String get faqFavoritesNotSyncingAnswer;

  /// No description provided for @faqAppFree.
  ///
  /// In en, this message translates to:
  /// **'Is the app free?'**
  String get faqAppFree;

  /// No description provided for @faqAppFreeAnswer.
  ///
  /// In en, this message translates to:
  /// **'Yes, the app is free. Some optional features may require an upgrade.'**
  String get faqAppFreeAnswer;

  /// No description provided for @termsUseOfApp.
  ///
  /// In en, this message translates to:
  /// **'Use of the App'**
  String get termsUseOfApp;

  /// No description provided for @termsUseOfAppBody.
  ///
  /// In en, this message translates to:
  /// **'The Prophets\' Journey App is intended for spiritual learning and personal use. Users are prohibited from misusing or attempting to damage the app.'**
  String get termsUseOfAppBody;

  /// No description provided for @termsAccountsSecurity.
  ///
  /// In en, this message translates to:
  /// **'Accounts and Security'**
  String get termsAccountsSecurity;

  /// No description provided for @termsAccountsSecurityBody.
  ///
  /// In en, this message translates to:
  /// **'Users are responsible for maintaining the security of their accounts and are advised not to share login details.'**
  String get termsAccountsSecurityBody;

  /// No description provided for @termsContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get termsContent;

  /// No description provided for @termsContentBody.
  ///
  /// In en, this message translates to:
  /// **'The app provides Islamic content such as duas and stories for educational and spiritual purposes. It does not guarantee absolute accuracy and encourages verification with trusted scholars.'**
  String get termsContentBody;

  /// No description provided for @termsUserInteractions.
  ///
  /// In en, this message translates to:
  /// **'User Interactions'**
  String get termsUserInteractions;

  /// No description provided for @termsUserInteractionsBody.
  ///
  /// In en, this message translates to:
  /// **'Users must not upload harmful, offensive, or inappropriate content.'**
  String get termsUserInteractionsBody;

  /// No description provided for @termsUpdatesChanges.
  ///
  /// In en, this message translates to:
  /// **'Updates and Changes'**
  String get termsUpdatesChanges;

  /// No description provided for @termsUpdatesChangesBody.
  ///
  /// In en, this message translates to:
  /// **'The app may be updated or modified, and continued use implies acceptance of these changes.'**
  String get termsUpdatesChangesBody;

  /// No description provided for @termsLimitationLiability.
  ///
  /// In en, this message translates to:
  /// **'Limitation of Liability'**
  String get termsLimitationLiability;

  /// No description provided for @termsLimitationLiabilityBody.
  ///
  /// In en, this message translates to:
  /// **'The app disclaims responsibility for any losses, damages, or issues resulting from its use.'**
  String get termsLimitationLiabilityBody;

  /// No description provided for @termsTermination.
  ///
  /// In en, this message translates to:
  /// **'Termination'**
  String get termsTermination;

  /// No description provided for @termsTerminationBody.
  ///
  /// In en, this message translates to:
  /// **'Accounts violating the terms may be suspended or terminated.'**
  String get termsTerminationBody;

  /// No description provided for @termsAcceptance.
  ///
  /// In en, this message translates to:
  /// **'Acceptance'**
  String get termsAcceptance;

  /// No description provided for @termsAcceptanceBody.
  ///
  /// In en, this message translates to:
  /// **'Using the app signifies agreement to these terms of service.'**
  String get termsAcceptanceBody;

  /// No description provided for @privacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Your privacy is important to us. This policy explains how we handle your data.'**
  String get privacyIntro;

  /// No description provided for @privacyInfoWeCollect.
  ///
  /// In en, this message translates to:
  /// **'Information We Collect'**
  String get privacyInfoWeCollect;

  /// No description provided for @privacyInfoWeCollectBody.
  ///
  /// In en, this message translates to:
  /// **'• Basic profile information (name, email)\n• Usage data (favorites, history, settings)\n• Device info (for improving app performance)'**
  String get privacyInfoWeCollectBody;

  /// No description provided for @privacyHowWeUse.
  ///
  /// In en, this message translates to:
  /// **'How We Use Your Information'**
  String get privacyHowWeUse;

  /// No description provided for @privacyHowWeUseBody.
  ///
  /// In en, this message translates to:
  /// **'• To personalize your experience\n• To save your dua history, favorites, and progress\n• To improve app performance\n• To send reminders and notifications (only if enabled)'**
  String get privacyHowWeUseBody;

  /// No description provided for @privacyDataProtection.
  ///
  /// In en, this message translates to:
  /// **'Data Protection'**
  String get privacyDataProtection;

  /// No description provided for @privacyDataProtectionBody.
  ///
  /// In en, this message translates to:
  /// **'We do not sell or share your personal information with third parties.\nWe apply reasonable security measures to protect your data.'**
  String get privacyDataProtectionBody;

  /// No description provided for @privacyPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get privacyPermissions;

  /// No description provided for @privacyPermissionsBody.
  ///
  /// In en, this message translates to:
  /// **'The app may request access to:\n• Notifications (optional)\n• Internet connection (to load content)'**
  String get privacyPermissionsBody;

  /// No description provided for @privacyYourChoices.
  ///
  /// In en, this message translates to:
  /// **'Your Choices'**
  String get privacyYourChoices;

  /// No description provided for @privacyYourChoicesBody.
  ///
  /// In en, this message translates to:
  /// **'You can:\n• Disable notifications\n• Request data deletion\n• Update or delete your account'**
  String get privacyYourChoicesBody;

  /// No description provided for @privacyChildrensPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Children\'s Privacy'**
  String get privacyChildrensPrivacy;

  /// No description provided for @privacyChildrensPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'We do not knowingly collect data from children under 13 without parental consent.'**
  String get privacyChildrensPrivacyBody;

  /// No description provided for @privacyUpdates.
  ///
  /// In en, this message translates to:
  /// **'Updates to Privacy Policy'**
  String get privacyUpdates;

  /// No description provided for @privacyUpdatesBody.
  ///
  /// In en, this message translates to:
  /// **'We may update this policy. Continued use of the app means you accept the changes.'**
  String get privacyUpdatesBody;

  /// No description provided for @privacyContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get privacyContact;

  /// No description provided for @privacyContactBody.
  ///
  /// In en, this message translates to:
  /// **'If you have questions, you can contact us anytime.'**
  String get privacyContactBody;

  /// No description provided for @customizeYourExperience.
  ///
  /// In en, this message translates to:
  /// **'Customize your experience'**
  String get customizeYourExperience;

  /// No description provided for @chooseBackground.
  ///
  /// In en, this message translates to:
  /// **'Choose Background'**
  String get chooseBackground;

  /// No description provided for @backgroundSand.
  ///
  /// In en, this message translates to:
  /// **'Sand'**
  String get backgroundSand;

  /// No description provided for @backgroundLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get backgroundLight;

  /// No description provided for @backgroundNightSky.
  ///
  /// In en, this message translates to:
  /// **'Night Sky'**
  String get backgroundNightSky;

  /// No description provided for @backgroundDesert.
  ///
  /// In en, this message translates to:
  /// **'Desert'**
  String get backgroundDesert;

  /// No description provided for @backgroundOasisBlue.
  ///
  /// In en, this message translates to:
  /// **'Oasis Blue'**
  String get backgroundOasisBlue;

  /// No description provided for @backgroundMasjid.
  ///
  /// In en, this message translates to:
  /// **'Masjid'**
  String get backgroundMasjid;

  /// No description provided for @intensity.
  ///
  /// In en, this message translates to:
  /// **'Intensity'**
  String get intensity;

  /// No description provided for @subtle.
  ///
  /// In en, this message translates to:
  /// **'Subtle'**
  String get subtle;

  /// No description provided for @strong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get strong;

  /// No description provided for @resetToDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset to Default'**
  String get resetToDefault;

  /// No description provided for @applyChanges.
  ///
  /// In en, this message translates to:
  /// **'Apply Changes'**
  String get applyChanges;

  /// No description provided for @selectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Selected: {label}'**
  String selectedLabel(Object label);

  /// No description provided for @recommendedStories.
  ///
  /// In en, this message translates to:
  /// **'Recommended Stories'**
  String get recommendedStories;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @recentReadings.
  ///
  /// In en, this message translates to:
  /// **'Recent Readings'**
  String get recentReadings;

  /// No description provided for @chapterPercentComplete.
  ///
  /// In en, this message translates to:
  /// **'Chapter {chapter}. {percent}% complete'**
  String chapterPercentComplete(Object chapter, Object percent);

  /// No description provided for @gratitude.
  ///
  /// In en, this message translates to:
  /// **'Gratitude'**
  String get gratitude;

  /// No description provided for @inspiredBySulaiman.
  ///
  /// In en, this message translates to:
  /// **'Inspired by the story of the Sulaiman (AS)'**
  String get inspiredBySulaiman;

  /// No description provided for @verseWithHardshipEase.
  ///
  /// In en, this message translates to:
  /// **'Indeed, with hardship comes ease.'**
  String get verseWithHardshipEase;

  /// No description provided for @surahAshSharh946.
  ///
  /// In en, this message translates to:
  /// **'Surah Ash-Sharh, 94:6'**
  String get surahAshSharh946;

  /// No description provided for @timeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} hours ago'**
  String timeHoursAgo(Object n);

  /// No description provided for @time1DayAgo.
  ///
  /// In en, this message translates to:
  /// **'1 day ago'**
  String get time1DayAgo;

  /// No description provided for @timeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} days ago'**
  String timeDaysAgo(Object n);

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAll;

  /// No description provided for @categoryMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get categoryMorning;

  /// No description provided for @categoryEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get categoryEvening;

  /// No description provided for @categoryProtection.
  ///
  /// In en, this message translates to:
  /// **'Protection'**
  String get categoryProtection;

  /// No description provided for @categoryGratitude.
  ///
  /// In en, this message translates to:
  /// **'Gratitude'**
  String get categoryGratitude;

  /// No description provided for @categoryForgiveness.
  ///
  /// In en, this message translates to:
  /// **'Forgiveness'**
  String get categoryForgiveness;

  /// No description provided for @categoryParents.
  ///
  /// In en, this message translates to:
  /// **'Parents'**
  String get categoryParents;

  /// No description provided for @categoryAnxiety.
  ///
  /// In en, this message translates to:
  /// **'Anxiety'**
  String get categoryAnxiety;

  /// No description provided for @categoryTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get categoryTravel;

  /// No description provided for @duaaPageTitleMorning.
  ///
  /// In en, this message translates to:
  /// **'Duaa of morning'**
  String get duaaPageTitleMorning;

  /// No description provided for @duaaPageTitleEvening.
  ///
  /// In en, this message translates to:
  /// **'Duaa of evening'**
  String get duaaPageTitleEvening;

  /// No description provided for @duaaPageTitleProtection.
  ///
  /// In en, this message translates to:
  /// **'Duaa of protection'**
  String get duaaPageTitleProtection;

  /// No description provided for @duaaPageTitleGratitude.
  ///
  /// In en, this message translates to:
  /// **'Dua for gratitude'**
  String get duaaPageTitleGratitude;

  /// No description provided for @duaaPageTitleForgiveness.
  ///
  /// In en, this message translates to:
  /// **'Dua for forgiveness'**
  String get duaaPageTitleForgiveness;

  /// No description provided for @duaaPageTitleParents.
  ///
  /// In en, this message translates to:
  /// **'Duaa of parents'**
  String get duaaPageTitleParents;

  /// No description provided for @duaaPageTitleAnxiety.
  ///
  /// In en, this message translates to:
  /// **'Dua for anxiety & stress'**
  String get duaaPageTitleAnxiety;

  /// No description provided for @duaaPageTitleTravel.
  ///
  /// In en, this message translates to:
  /// **'Duaa of travel'**
  String get duaaPageTitleTravel;

  /// No description provided for @translationMorningDua.
  ///
  /// In en, this message translates to:
  /// **'All praise is for Allah who gave us life after having taken it from us, and to Him is the resurrection.'**
  String get translationMorningDua;

  /// No description provided for @benefitMorning1.
  ///
  /// In en, this message translates to:
  /// **'First words upon waking'**
  String get benefitMorning1;

  /// No description provided for @benefitMorning2.
  ///
  /// In en, this message translates to:
  /// **'Thanks Allah for a new day'**
  String get benefitMorning2;

  /// No description provided for @benefitMorning3.
  ///
  /// In en, this message translates to:
  /// **'Reminds us of resurrection'**
  String get benefitMorning3;

  /// No description provided for @benefitMorning4.
  ///
  /// In en, this message translates to:
  /// **'Sets a positive tone for the day'**
  String get benefitMorning4;

  /// No description provided for @translationEveningDua.
  ///
  /// In en, this message translates to:
  /// **'In Your name, O Allah, I die and I live.'**
  String get translationEveningDua;

  /// No description provided for @benefitEvening1.
  ///
  /// In en, this message translates to:
  /// **'Perfect dua before sleep'**
  String get benefitEvening1;

  /// No description provided for @benefitEvening2.
  ///
  /// In en, this message translates to:
  /// **'Prepares the soul for rest'**
  String get benefitEvening2;

  /// No description provided for @benefitEvening3.
  ///
  /// In en, this message translates to:
  /// **'Seeks Allah\'s protection during the night'**
  String get benefitEvening3;

  /// No description provided for @translationProtectionDua.
  ///
  /// In en, this message translates to:
  /// **'O Allah, protect me from in front of me, behind me, on my right, and on my left.'**
  String get translationProtectionDua;

  /// No description provided for @benefitProtection1.
  ///
  /// In en, this message translates to:
  /// **'Protects from harm throughout the day'**
  String get benefitProtection1;

  /// No description provided for @benefitProtection2.
  ///
  /// In en, this message translates to:
  /// **'Shields from accidents and calamities'**
  String get benefitProtection2;

  /// No description provided for @benefitProtection3.
  ///
  /// In en, this message translates to:
  /// **'Brings peace of mind'**
  String get benefitProtection3;

  /// No description provided for @benefitProtection4.
  ///
  /// In en, this message translates to:
  /// **'Recommended in the morning and evening'**
  String get benefitProtection4;

  /// No description provided for @translationGratitudeDua.
  ///
  /// In en, this message translates to:
  /// **'O Allah, make my heart grateful for Your blessings, bless for me what You have given me, and increase me in constant gratitude to You.'**
  String get translationGratitudeDua;

  /// No description provided for @benefitGratitude1.
  ///
  /// In en, this message translates to:
  /// **'Cultivates a grateful heart'**
  String get benefitGratitude1;

  /// No description provided for @benefitGratitude2.
  ///
  /// In en, this message translates to:
  /// **'Increases blessings'**
  String get benefitGratitude2;

  /// No description provided for @benefitGratitude3.
  ///
  /// In en, this message translates to:
  /// **'Brings contentment'**
  String get benefitGratitude3;

  /// No description provided for @benefitGratitude4.
  ///
  /// In en, this message translates to:
  /// **'Pleases Allah'**
  String get benefitGratitude4;

  /// No description provided for @translationForgivenessDua.
  ///
  /// In en, this message translates to:
  /// **'I seek forgiveness from Allah the Magnificent, there is no deity except Him, the Ever-Living, the Sustainer, and I repent to Him.'**
  String get translationForgivenessDua;

  /// No description provided for @benefitForgiveness1.
  ///
  /// In en, this message translates to:
  /// **'Erases sins and mistakes'**
  String get benefitForgiveness1;

  /// No description provided for @benefitForgiveness2.
  ///
  /// In en, this message translates to:
  /// **'Opens doors of mercy'**
  String get benefitForgiveness2;

  /// No description provided for @benefitForgiveness3.
  ///
  /// In en, this message translates to:
  /// **'Brings inner peace'**
  String get benefitForgiveness3;

  /// No description provided for @benefitForgiveness4.
  ///
  /// In en, this message translates to:
  /// **'Can be recited anytime'**
  String get benefitForgiveness4;

  /// No description provided for @translationParentsDua.
  ///
  /// In en, this message translates to:
  /// **'My Lord, have mercy upon them as they brought me up when I was small.'**
  String get translationParentsDua;

  /// No description provided for @benefitParents1.
  ///
  /// In en, this message translates to:
  /// **'Strengthens family bonds'**
  String get benefitParents1;

  /// No description provided for @benefitParents2.
  ///
  /// In en, this message translates to:
  /// **'Fulfills the duty toward parents'**
  String get benefitParents2;

  /// No description provided for @benefitParents3.
  ///
  /// In en, this message translates to:
  /// **'Increases blessings in your life'**
  String get benefitParents3;

  /// No description provided for @benefitParents4.
  ///
  /// In en, this message translates to:
  /// **'Shows gratitude to parents'**
  String get benefitParents4;

  /// No description provided for @translationAnxietyDua.
  ///
  /// In en, this message translates to:
  /// **'O Allah, I seek refuge in You from anxiety, grief, helplessness, and laziness.'**
  String get translationAnxietyDua;

  /// No description provided for @benefitAnxiety1.
  ///
  /// In en, this message translates to:
  /// **'Relieves stress and worry'**
  String get benefitAnxiety1;

  /// No description provided for @benefitAnxiety2.
  ///
  /// In en, this message translates to:
  /// **'Brings peace to the heart'**
  String get benefitAnxiety2;

  /// No description provided for @benefitAnxiety3.
  ///
  /// In en, this message translates to:
  /// **'Helps overcome difficulties'**
  String get benefitAnxiety3;

  /// No description provided for @benefitAnxiety4.
  ///
  /// In en, this message translates to:
  /// **'Provides spiritual strength'**
  String get benefitAnxiety4;

  /// No description provided for @translationTravelDua.
  ///
  /// In en, this message translates to:
  /// **'O Allah, make this journey good for us, bless it for us, and protect us in it from all harm.'**
  String get translationTravelDua;

  /// No description provided for @benefitTravel1.
  ///
  /// In en, this message translates to:
  /// **'Ensures safe travel'**
  String get benefitTravel1;

  /// No description provided for @benefitTravel2.
  ///
  /// In en, this message translates to:
  /// **'Acknowledges Allah\'s blessings'**
  String get benefitTravel2;

  /// No description provided for @benefitTravel3.
  ///
  /// In en, this message translates to:
  /// **'Protection during journey'**
  String get benefitTravel3;

  /// No description provided for @benefitTravel4.
  ///
  /// In en, this message translates to:
  /// **'Recommended when boarding transport'**
  String get benefitTravel4;

  /// No description provided for @yourSpiritualProgress.
  ///
  /// In en, this message translates to:
  /// **'Your Spiritual Progress'**
  String get yourSpiritualProgress;

  /// No description provided for @keepLearningAndEarningRewards.
  ///
  /// In en, this message translates to:
  /// **'Keep learning and earning rewards'**
  String get keepLearningAndEarningRewards;

  /// No description provided for @yourCurrentBalance.
  ///
  /// In en, this message translates to:
  /// **'Your current balance'**
  String get yourCurrentBalance;

  /// No description provided for @coinsToNextLevel.
  ///
  /// In en, this message translates to:
  /// **'{current}/{total} coins to next level'**
  String coinsToNextLevel(Object current, Object total);

  /// No description provided for @compareYourProgress.
  ///
  /// In en, this message translates to:
  /// **'Compare your progress'**
  String get compareYourProgress;

  /// No description provided for @badgesAndLevels.
  ///
  /// In en, this message translates to:
  /// **'Badges & Levels'**
  String get badgesAndLevels;

  /// No description provided for @yourAchievements.
  ///
  /// In en, this message translates to:
  /// **'Your achievements'**
  String get yourAchievements;

  /// No description provided for @spiritualShop.
  ///
  /// In en, this message translates to:
  /// **'Spiritual shop'**
  String get spiritualShop;

  /// No description provided for @beautifyYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Beautify your profile'**
  String get beautifyYourProfile;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @trackYourSpiritualJourney.
  ///
  /// In en, this message translates to:
  /// **'Track your spiritual journey'**
  String get trackYourSpiritualJourney;

  /// No description provided for @dailyReflection.
  ///
  /// In en, this message translates to:
  /// **'Daily Reflection'**
  String get dailyReflection;

  /// No description provided for @quickReflectionForSpiritualGrowth.
  ///
  /// In en, this message translates to:
  /// **'A quick reflection for spiritual growth.'**
  String get quickReflectionForSpiritualGrowth;

  /// No description provided for @whatsIncluded.
  ///
  /// In en, this message translates to:
  /// **'What\'s included'**
  String get whatsIncluded;

  /// No description provided for @chooseYourPlan.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Plan'**
  String get chooseYourPlan;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @quarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get quarterly;

  /// No description provided for @yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// No description provided for @bestValue.
  ///
  /// In en, this message translates to:
  /// **'Best Value'**
  String get bestValue;

  /// No description provided for @savePercent.
  ///
  /// In en, this message translates to:
  /// **'Save {percent}%'**
  String savePercent(Object percent);

  /// No description provided for @aiAssistant.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get aiAssistant;

  /// No description provided for @getExplanationsForAnyVerse.
  ///
  /// In en, this message translates to:
  /// **'Get explanations for any verse'**
  String get getExplanationsForAnyVerse;

  /// No description provided for @adFree.
  ///
  /// In en, this message translates to:
  /// **'Ad-Free'**
  String get adFree;

  /// No description provided for @distractionFreeExperience.
  ///
  /// In en, this message translates to:
  /// **'Distraction-free experience'**
  String get distractionFreeExperience;

  /// No description provided for @dayJourney30.
  ///
  /// In en, this message translates to:
  /// **'30-Day Journey'**
  String get dayJourney30;

  /// No description provided for @guidedSpiritualPrograms.
  ///
  /// In en, this message translates to:
  /// **'Guided spiritual programs'**
  String get guidedSpiritualPrograms;

  /// No description provided for @perMonth.
  ///
  /// In en, this message translates to:
  /// **'/month'**
  String get perMonth;

  /// No description provided for @perYear.
  ///
  /// In en, this message translates to:
  /// **'/year'**
  String get perYear;

  /// No description provided for @dayFreeTrialCancelAnytime.
  ///
  /// In en, this message translates to:
  /// **'7-day free trial • Cancel anytime'**
  String get dayFreeTrialCancelAnytime;

  /// No description provided for @yourWeeklySummary.
  ///
  /// In en, this message translates to:
  /// **'Your weekly summary'**
  String get yourWeeklySummary;

  /// No description provided for @coinsEarned.
  ///
  /// In en, this message translates to:
  /// **'Coins Earned'**
  String get coinsEarned;

  /// No description provided for @versesRead.
  ///
  /// In en, this message translates to:
  /// **'Verses Read'**
  String get versesRead;

  /// No description provided for @newBadgeEarned.
  ///
  /// In en, this message translates to:
  /// **'New Badge Earned'**
  String get newBadgeEarned;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get currentStreak;

  /// No description provided for @yourWeeklySpiritualProgress.
  ///
  /// In en, this message translates to:
  /// **'Your Weekly Spiritual Progress'**
  String get yourWeeklySpiritualProgress;

  /// No description provided for @yourWeeklyTotalCoins.
  ///
  /// In en, this message translates to:
  /// **'Your Weekly Total Coins'**
  String get yourWeeklyTotalCoins;

  /// No description provided for @detailedAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Detailed Analytics'**
  String get detailedAnalytics;

  /// No description provided for @readingTime.
  ///
  /// In en, this message translates to:
  /// **'Reading Time'**
  String get readingTime;

  /// No description provided for @chaptersCompleted.
  ///
  /// In en, this message translates to:
  /// **'Chapters Completed'**
  String get chaptersCompleted;

  /// No description provided for @totalChapters.
  ///
  /// In en, this message translates to:
  /// **'Total chapters'**
  String get totalChapters;

  /// No description provided for @longestStreak.
  ///
  /// In en, this message translates to:
  /// **'Longest Streak'**
  String get longestStreak;

  /// No description provided for @personalRecord.
  ///
  /// In en, this message translates to:
  /// **'Personal record'**
  String get personalRecord;

  /// No description provided for @favoriteChapter.
  ///
  /// In en, this message translates to:
  /// **'Favorite Chapter'**
  String get favoriteChapter;

  /// No description provided for @mostRead.
  ///
  /// In en, this message translates to:
  /// **'Most read'**
  String get mostRead;

  /// No description provided for @bestAmongYouQuote.
  ///
  /// In en, this message translates to:
  /// **'The best among you are those who learn the Quran and teach it.'**
  String get bestAmongYouQuote;

  /// No description provided for @keepLearning.
  ///
  /// In en, this message translates to:
  /// **'Keep learning'**
  String get keepLearning;

  /// No description provided for @dayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get dayMon;

  /// No description provided for @dayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get dayTue;

  /// No description provided for @dayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get dayWed;

  /// No description provided for @dayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get dayThu;

  /// No description provided for @dayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get dayFri;

  /// No description provided for @daySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get daySat;

  /// No description provided for @daySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get daySun;

  /// No description provided for @chapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// No description provided for @transformEffortsIntoBlessings.
  ///
  /// In en, this message translates to:
  /// **'Transform your efforts into blessings.'**
  String get transformEffortsIntoBlessings;

  /// No description provided for @searchForSpiritualObject.
  ///
  /// In en, this message translates to:
  /// **'Search for a spiritual object'**
  String get searchForSpiritualObject;

  /// No description provided for @decorations.
  ///
  /// In en, this message translates to:
  /// **'Decorations'**
  String get decorations;

  /// No description provided for @religiousClothing.
  ///
  /// In en, this message translates to:
  /// **'Religious Clothing'**
  String get religiousClothing;

  /// No description provided for @visualEffects.
  ///
  /// In en, this message translates to:
  /// **'Visual Effects'**
  String get visualEffects;

  /// No description provided for @spiritualAccessories.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Accessories'**
  String get spiritualAccessories;

  /// No description provided for @collectBadgesAsYouGrow.
  ///
  /// In en, this message translates to:
  /// **'Collect badges as you grow in knowledge'**
  String get collectBadgesAsYouGrow;

  /// No description provided for @ofNUnlockedM.
  ///
  /// In en, this message translates to:
  /// **'{unlocked} of {total} unlocked'**
  String ofNUnlockedM(Object total, Object unlocked);

  /// No description provided for @learnerBadge.
  ///
  /// In en, this message translates to:
  /// **'Learner'**
  String get learnerBadge;

  /// No description provided for @beginnerBadge.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get beginnerBadge;

  /// No description provided for @steadySeekerBadge.
  ///
  /// In en, this message translates to:
  /// **'Steady Seeker'**
  String get steadySeekerBadge;

  /// No description provided for @ambassadorBadge.
  ///
  /// In en, this message translates to:
  /// **'Ambassador'**
  String get ambassadorBadge;

  /// No description provided for @devotedReaderBadge.
  ///
  /// In en, this message translates to:
  /// **'Devoted Reader'**
  String get devotedReaderBadge;

  /// No description provided for @spiritualPathfinderBadge.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Pathfinder'**
  String get spiritualPathfinderBadge;

  /// No description provided for @moonlightStreakBadge.
  ///
  /// In en, this message translates to:
  /// **'Moonlight Streak'**
  String get moonlightStreakBadge;

  /// No description provided for @illuminatedPathBadge.
  ///
  /// In en, this message translates to:
  /// **'Illuminated Path'**
  String get illuminatedPathBadge;

  /// No description provided for @storiesCompleted10.
  ///
  /// In en, this message translates to:
  /// **'10 stories completed'**
  String get storiesCompleted10;

  /// No description provided for @firstQuranStoryRead.
  ///
  /// In en, this message translates to:
  /// **'First Quran story read'**
  String get firstQuranStoryRead;

  /// No description provided for @invite3FriendsDesc.
  ///
  /// In en, this message translates to:
  /// **'Invite 3 Friends'**
  String get invite3FriendsDesc;

  /// No description provided for @daysOfDailyReflection7.
  ///
  /// In en, this message translates to:
  /// **'7 days of daily reflection'**
  String get daysOfDailyReflection7;

  /// No description provided for @daysOfDailyReflection14.
  ///
  /// In en, this message translates to:
  /// **'14 days of daily reflection'**
  String get daysOfDailyReflection14;

  /// No description provided for @daysOfDailyReflection21.
  ///
  /// In en, this message translates to:
  /// **'21 days of daily reflection'**
  String get daysOfDailyReflection21;

  /// No description provided for @thirtyDayStreak.
  ///
  /// In en, this message translates to:
  /// **'30-Day Streak'**
  String get thirtyDayStreak;

  /// No description provided for @quranMastery.
  ///
  /// In en, this message translates to:
  /// **'Qur\'an Mastery'**
  String get quranMastery;

  /// No description provided for @salamLittleExplorer.
  ///
  /// In en, this message translates to:
  /// **'Salam, Little Explorer!'**
  String get salamLittleExplorer;

  /// No description provided for @readyForAmazingStoriesToday.
  ///
  /// In en, this message translates to:
  /// **'Ready for amazing stories today?'**
  String get readyForAmazingStoriesToday;

  /// No description provided for @noStoryYet.
  ///
  /// In en, this message translates to:
  /// **'No story yet'**
  String get noStoryYet;

  /// No description provided for @tapAnyStoryBelowToBegin.
  ///
  /// In en, this message translates to:
  /// **'Tap any story below to begin'**
  String get tapAnyStoryBelowToBegin;

  /// No description provided for @prophetIbrahimAsAndTheBigTest.
  ///
  /// In en, this message translates to:
  /// **'Prophet Ibrahim (AS) and the Big Test'**
  String get prophetIbrahimAsAndTheBigTest;

  /// No description provided for @pickAStoryToRead.
  ///
  /// In en, this message translates to:
  /// **'Pick a story to read'**
  String get pickAStoryToRead;

  /// No description provided for @funQuiz.
  ///
  /// In en, this message translates to:
  /// **'Fun Quiz'**
  String get funQuiz;

  /// No description provided for @whoBuiltTheBigBoatArk.
  ///
  /// In en, this message translates to:
  /// **'Who built the big boat (Ark)?'**
  String get whoBuiltTheBigBoatArk;

  /// No description provided for @prophetAdamAs.
  ///
  /// In en, this message translates to:
  /// **'Prophet Adam'**
  String get prophetAdamAs;

  /// No description provided for @prophetNuhAsAndTheArk.
  ///
  /// In en, this message translates to:
  /// **'Prophet Nuh (AS) and the Ark'**
  String get prophetNuhAsAndTheArk;

  /// No description provided for @prophetMusaAsAndTheSea.
  ///
  /// In en, this message translates to:
  /// **'Prophet Musa (AS) and the Sea'**
  String get prophetMusaAsAndTheSea;

  /// No description provided for @prophetYusufAsTheDream.
  ///
  /// In en, this message translates to:
  /// **'Prophet Yusuf (AS) The Dream'**
  String get prophetYusufAsTheDream;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchForStoryProphetsThemes.
  ///
  /// In en, this message translates to:
  /// **'Search for a Story, Prophets, themes'**
  String get searchForStoryProphetsThemes;

  /// No description provided for @popularSearches.
  ///
  /// In en, this message translates to:
  /// **'Popular Searches'**
  String get popularSearches;

  /// No description provided for @prophetYusuf.
  ///
  /// In en, this message translates to:
  /// **'Prophet Yusuf'**
  String get prophetYusuf;

  /// No description provided for @miracle.
  ///
  /// In en, this message translates to:
  /// **'Miracle'**
  String get miracle;

  /// No description provided for @faith.
  ///
  /// In en, this message translates to:
  /// **'Faith'**
  String get faith;

  /// No description provided for @theGreatFlood.
  ///
  /// In en, this message translates to:
  /// **'The great flood'**
  String get theGreatFlood;

  /// No description provided for @splittingOfTheSea.
  ///
  /// In en, this message translates to:
  /// **'Splitting of the sea'**
  String get splittingOfTheSea;

  /// No description provided for @emailVerification.
  ///
  /// In en, this message translates to:
  /// **'Email Verification'**
  String get emailVerification;

  /// No description provided for @phoneVerification.
  ///
  /// In en, this message translates to:
  /// **'Phone Verification'**
  String get phoneVerification;

  /// No description provided for @getYourCode.
  ///
  /// In en, this message translates to:
  /// **'Get Your Code'**
  String get getYourCode;

  /// No description provided for @pleaseEnter4DigitCodeSentToEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 4 digit code sent to your email address'**
  String get pleaseEnter4DigitCodeSentToEmail;

  /// No description provided for @pleaseEnter4DigitCodeSentToPhone.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 4 digit code sent to your phone number'**
  String get pleaseEnter4DigitCodeSentToPhone;

  /// No description provided for @enterVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter Verification code'**
  String get enterVerificationCode;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @didntReceiveCodeResendOtp.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the code? Resend OTP'**
  String get didntReceiveCodeResendOtp;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @inputYourDetails.
  ///
  /// In en, this message translates to:
  /// **'Input your details'**
  String get inputYourDetails;

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'Congratulations'**
  String get congratulations;

  /// No description provided for @youHaveSuccessfullyResetPassword.
  ///
  /// In en, this message translates to:
  /// **'You have successfully reset your password'**
  String get youHaveSuccessfullyResetPassword;

  /// No description provided for @enjoyYourExperience.
  ///
  /// In en, this message translates to:
  /// **'Enjoy your experience'**
  String get enjoyYourExperience;

  /// No description provided for @continueToLogin.
  ///
  /// In en, this message translates to:
  /// **'Continue to Login'**
  String get continueToLogin;

  /// No description provided for @pleaseEnterPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get pleaseEnterPhoneNumber;

  /// No description provided for @pleaseEnterEmailOrPhone.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email or phone number'**
  String get pleaseEnterEmailOrPhone;

  /// No description provided for @validPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get validPhoneNumber;

  /// No description provided for @pleaseEnterVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Please enter the verification code'**
  String get pleaseEnterVerificationCode;

  /// No description provided for @codeSent.
  ///
  /// In en, this message translates to:
  /// **'We have sent the code to your contact'**
  String get codeSent;

  /// No description provided for @failedToSendCode.
  ///
  /// In en, this message translates to:
  /// **'Failed to send code. Please try again.'**
  String get failedToSendCode;

  /// No description provided for @pleaseWaitBeforeResend.
  ///
  /// In en, this message translates to:
  /// **'Please wait {time} before requesting again'**
  String pleaseWaitBeforeResend(Object time);

  /// No description provided for @passwordMustContainCapitalAndNumber.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one capital letter and one number'**
  String get passwordMustContainCapitalAndNumber;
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
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
