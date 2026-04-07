import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ta.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ta')
  ];

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title for the topic can extend to two lines in this header'**
  String get title;

  /// No description provided for @converse.
  ///
  /// In en, this message translates to:
  /// **'Converse'**
  String get converse;

  /// No description provided for @todayQuestion.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Question'**
  String get todayQuestion;

  /// No description provided for @candidatesResponse.
  ///
  /// In en, this message translates to:
  /// **'Candidates Response'**
  String get candidatesResponse;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'HOME'**
  String get home;

  /// No description provided for @homeSub.
  ///
  /// In en, this message translates to:
  /// **'Fiber & AirFiber'**
  String get homeSub;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'MOBILE'**
  String get mobile;

  /// No description provided for @mobileSub.
  ///
  /// In en, this message translates to:
  /// **'True 5G speeds'**
  String get mobileSub;

  /// No description provided for @entertainment.
  ///
  /// In en, this message translates to:
  /// **'ENTERTAINMENT'**
  String get entertainment;

  /// No description provided for @entSub.
  ///
  /// In en, this message translates to:
  /// **'TV, music & games'**
  String get entSub;

  /// No description provided for @finance.
  ///
  /// In en, this message translates to:
  /// **'FINANCE'**
  String get finance;

  /// No description provided for @financeSub.
  ///
  /// In en, this message translates to:
  /// **'One-stop finance'**
  String get financeSub;

  /// No description provided for @news.
  ///
  /// In en, this message translates to:
  /// **'NEWS'**
  String get news;

  /// No description provided for @newsSub.
  ///
  /// In en, this message translates to:
  /// **'Live updates'**
  String get newsSub;

  /// No description provided for @shopping.
  ///
  /// In en, this message translates to:
  /// **'SHOPPING'**
  String get shopping;

  /// No description provided for @shoppingSub.
  ///
  /// In en, this message translates to:
  /// **'Best deals'**
  String get shoppingSub;

  /// No description provided for @mutual.
  ///
  /// In en, this message translates to:
  /// **'MUTUAL FUNDS'**
  String get mutual;

  /// No description provided for @mutualSub.
  ///
  /// In en, this message translates to:
  /// **'JioBlackRock'**
  String get mutualSub;

  /// No description provided for @offers.
  ///
  /// In en, this message translates to:
  /// **'OFFERS'**
  String get offers;

  /// No description provided for @offersSub.
  ///
  /// In en, this message translates to:
  /// **'Exclusive offers'**
  String get offersSub;

  /// No description provided for @newUser.
  ///
  /// In en, this message translates to:
  /// **'New user'**
  String get newUser;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @existingUser.
  ///
  /// In en, this message translates to:
  /// **'Existing user'**
  String get existingUser;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile #'**
  String get mobileNumber;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @otp.
  ///
  /// In en, this message translates to:
  /// **'OTP'**
  String get otp;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name :'**
  String get name;

  /// No description provided for @dob.
  ///
  /// In en, this message translates to:
  /// **'D.O.B :'**
  String get dob;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender :'**
  String get gender;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location :'**
  String get location;

  /// No description provided for @enterState.
  ///
  /// In en, this message translates to:
  /// **'Enter State'**
  String get enterState;

  /// No description provided for @enterDistrict.
  ///
  /// In en, this message translates to:
  /// **'Enter District'**
  String get enterDistrict;

  /// No description provided for @enterZone.
  ///
  /// In en, this message translates to:
  /// **'Enter Zone'**
  String get enterZone;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @tamil.
  ///
  /// In en, this message translates to:
  /// **'தமிழ்'**
  String get tamil;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'ta': return AppLocalizationsTa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
