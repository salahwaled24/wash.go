import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// No description provided for @error_unexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get error_unexpected;

  /// No description provided for @error_invalid_password.
  ///
  /// In en, this message translates to:
  /// **'Invalid password'**
  String get error_invalid_password;

  /// No description provided for @error_invalid_credentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid Email Or PhoneNumber'**
  String get error_invalid_credentials;

  /// No description provided for @error_user_not_found.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get error_user_not_found;

  /// No description provided for @error_unauthorized.
  ///
  /// In en, this message translates to:
  /// **'You are not authorized'**
  String get error_unauthorized;

  /// No description provided for @error_account_suspended.
  ///
  /// In en, this message translates to:
  /// **'Your account has been suspended'**
  String get error_account_suspended;

  /// No description provided for @error_connection_timeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timeout. Please try again.'**
  String get error_connection_timeout;

  /// No description provided for @error_send_timeout.
  ///
  /// In en, this message translates to:
  /// **'Request took too long to send'**
  String get error_send_timeout;

  /// No description provided for @error_receive_timeout.
  ///
  /// In en, this message translates to:
  /// **'Server is taking too long to respond'**
  String get error_receive_timeout;

  /// No description provided for @error_bad_certificate.
  ///
  /// In en, this message translates to:
  /// **'Secure connection failed'**
  String get error_bad_certificate;

  /// No description provided for @error_no_internet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get error_no_internet;

  /// No description provided for @error_connection_error.
  ///
  /// In en, this message translates to:
  /// **'Unable to reach server'**
  String get error_connection_error;

  /// No description provided for @error_ssl_failed.
  ///
  /// In en, this message translates to:
  /// **'Secure connection failed (SSL)'**
  String get error_ssl_failed;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @forgetPassword.
  ///
  /// In en, this message translates to:
  /// **'Forget Password'**
  String get forgetPassword;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @pleaseEnterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get pleaseEnterYourPhoneNumber;

  /// No description provided for @pleaseEnterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get pleaseEnterYourPassword;

  /// No description provided for @pleaseEnterYourFullName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get pleaseEnterYourFullName;

  /// No description provided for @pleasEnterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get pleasEnterYourEmail;

  /// No description provided for @passwordMustBeAtLeast8Characters.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMustBeAtLeast8Characters;

  /// No description provided for @enterYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterYourPhone;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @reenterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get reenterYourPassword;

  /// No description provided for @restartPassword.
  ///
  /// In en, this message translates to:
  /// **'Restart password'**
  String get restartPassword;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'next'**
  String get next;

  /// No description provided for @verifyYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Verify your phone number'**
  String get verifyYourPhone;

  /// No description provided for @enterVerifyCode.
  ///
  /// In en, this message translates to:
  /// **'Enter verify code'**
  String get enterVerifyCode;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'verify'**
  String get verify;

  /// No description provided for @passwordIsChangedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'password is changed successfully'**
  String get passwordIsChangedSuccessfully;

  /// No description provided for @passwordIsNotMatched.
  ///
  /// In en, this message translates to:
  /// **'password is not matched'**
  String get passwordIsNotMatched;

  /// No description provided for @dailyBookings.
  ///
  /// In en, this message translates to:
  /// **'Daily bookings'**
  String get dailyBookings;

  /// No description provided for @todaySummary.
  ///
  /// In en, this message translates to:
  /// **'Today summary'**
  String get todaySummary;

  /// No description provided for @yourAccount.
  ///
  /// In en, this message translates to:
  /// **'Your Account'**
  String get yourAccount;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noReservationYet.
  ///
  /// In en, this message translates to:
  /// **'No reservations yet'**
  String get noReservationYet;

  /// No description provided for @setting.
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get setting;

  /// No description provided for @pleaseAllowTheAppToAccessYourLocationFromYourDeviceSettings.
  ///
  /// In en, this message translates to:
  /// **'Please allow the app to access your location from your device settings.'**
  String get pleaseAllowTheAppToAccessYourLocationFromYourDeviceSettings;

  /// No description provided for @numberOfUpcomingBookings.
  ///
  /// In en, this message translates to:
  /// **'upcoming bookings'**
  String get numberOfUpcomingBookings;

  /// No description provided for @numberOfReservationsToday.
  ///
  /// In en, this message translates to:
  /// **'Completed bookings'**
  String get numberOfReservationsToday;

  /// No description provided for @upcomingBookings.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Bookings'**
  String get upcomingBookings;

  /// No description provided for @theDataHasBeenUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'The data has been updated successfully'**
  String get theDataHasBeenUpdatedSuccessfully;

  /// No description provided for @updateData.
  ///
  /// In en, this message translates to:
  /// **'Update data'**
  String get updateData;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @sure.
  ///
  /// In en, this message translates to:
  /// **'Sure'**
  String get sure;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @orderNo.
  ///
  /// In en, this message translates to:
  /// **'Order no'**
  String get orderNo;

  /// No description provided for @changeStatus.
  ///
  /// In en, this message translates to:
  /// **'Change the status'**
  String get changeStatus;

  /// No description provided for @areYouSureYouWantToChangeTheStatus.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to change the status?'**
  String get areYouSureYouWantToChangeTheStatus;

  /// No description provided for @inRoad.
  ///
  /// In en, this message translates to:
  /// **'In road'**
  String get inRoad;

  /// No description provided for @washing.
  ///
  /// In en, this message translates to:
  /// **'Washing'**
  String get washing;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @startService.
  ///
  /// In en, this message translates to:
  /// **'Start Service'**
  String get startService;

  /// No description provided for @startWashing.
  ///
  /// In en, this message translates to:
  /// **'Start washing'**
  String get startWashing;

  /// No description provided for @endWashing.
  ///
  /// In en, this message translates to:
  /// **'End washing'**
  String get endWashing;

  /// No description provided for @completedService.
  ///
  /// In en, this message translates to:
  /// **'Completed service'**
  String get completedService;

  /// No description provided for @detailsOrder.
  ///
  /// In en, this message translates to:
  /// **'Details Order'**
  String get detailsOrder;

  /// No description provided for @orderNotes.
  ///
  /// In en, this message translates to:
  /// **'Order notes'**
  String get orderNotes;

  /// No description provided for @updateOrder.
  ///
  /// In en, this message translates to:
  /// **'Update order'**
  String get updateOrder;

  /// No description provided for @attachPhotos.
  ///
  /// In en, this message translates to:
  /// **'Attach photos'**
  String get attachPhotos;

  /// No description provided for @sentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Sent successfully'**
  String get sentSuccessfully;

  /// No description provided for @areYouFacingProblem.
  ///
  /// In en, this message translates to:
  /// **'Are you facing a problem?'**
  String get areYouFacingProblem;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @noProblemTypesAreAvailable.
  ///
  /// In en, this message translates to:
  /// **'No problem types are available'**
  String get noProblemTypesAreAvailable;

  /// No description provided for @anErrorOccurredWhileLoadingProblems.
  ///
  /// In en, this message translates to:
  /// **'No problem types are available'**
  String get anErrorOccurredWhileLoadingProblems;

  /// No description provided for @typeTheReason.
  ///
  /// In en, this message translates to:
  /// **'Type the reason'**
  String get typeTheReason;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @areYouSureYouWantToLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get areYouSureYouWantToLogout;

  /// No description provided for @thePhoneNumberMustBe10DigitsLong.
  ///
  /// In en, this message translates to:
  /// **'The phone number must be 10 digits long when starting with 0.'**
  String get thePhoneNumberMustBe10DigitsLong;

  /// No description provided for @thePhoneNumberMustBe9Digits.
  ///
  /// In en, this message translates to:
  /// **'The phone number must be 9 digits.'**
  String get thePhoneNumberMustBe9Digits;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Here to serve you'**
  String get onboardingTitle;

  /// No description provided for @onboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A specialized car washing team'**
  String get onboardingSubtitle;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @guestLogin.
  ///
  /// In en, this message translates to:
  /// **'Guest Login'**
  String get guestLogin;

  /// No description provided for @newRegister.
  ///
  /// In en, this message translates to:
  /// **'New Register'**
  String get newRegister;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @agreeToTerms.
  ///
  /// In en, this message translates to:
  /// **'Accept terms and conditions'**
  String get agreeToTerms;

  /// No description provided for @myVehicles.
  ///
  /// In en, this message translates to:
  /// **'My Vehicles'**
  String get myVehicles;

  /// No description provided for @subscriptionsTab.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptionsTab;

  /// No description provided for @currentSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Current Subscriptions'**
  String get currentSubscriptions;

  /// No description provided for @previousSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Previous Subscriptions'**
  String get previousSubscriptions;

  /// No description provided for @noVehiclesFound.
  ///
  /// In en, this message translates to:
  /// **'You have no vehicles'**
  String get noVehiclesFound;

  /// No description provided for @addVehicle.
  ///
  /// In en, this message translates to:
  /// **'Add Vehicle'**
  String get addVehicle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @helloGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello 👋'**
  String get helloGreeting;

  /// No description provided for @tryTrialWash.
  ///
  /// In en, this message translates to:
  /// **'Try your trial wash and enjoy'**
  String get tryTrialWash;

  /// No description provided for @tryNow.
  ///
  /// In en, this message translates to:
  /// **'Try Now'**
  String get tryNow;

  /// No description provided for @packages.
  ///
  /// In en, this message translates to:
  /// **'Packages'**
  String get packages;

  /// No description provided for @searchHere.
  ///
  /// In en, this message translates to:
  /// **'Search here'**
  String get searchHere;

  /// No description provided for @awesomeWashPackage.
  ///
  /// In en, this message translates to:
  /// **'Awesome Wash Package'**
  String get awesomeWashPackage;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'price'**
  String get price;

  /// No description provided for @packageDescriptionPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Product description and package overview detailing the service'**
  String get packageDescriptionPlaceholder;

  /// No description provided for @washProcess.
  ///
  /// In en, this message translates to:
  /// **'Wash process'**
  String get washProcess;

  /// No description provided for @renewPackage.
  ///
  /// In en, this message translates to:
  /// **'Renew Package'**
  String get renewPackage;

  /// No description provided for @ratePackage.
  ///
  /// In en, this message translates to:
  /// **'Rate Package'**
  String get ratePackage;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @mySubscriptions.
  ///
  /// In en, this message translates to:
  /// **'My Subscriptions'**
  String get mySubscriptions;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @topRated.
  ///
  /// In en, this message translates to:
  /// **'Top Rated'**
  String get topRated;

  /// No description provided for @highestPrice.
  ///
  /// In en, this message translates to:
  /// **'Highest Price'**
  String get highestPrice;

  /// No description provided for @lowestPrice.
  ///
  /// In en, this message translates to:
  /// **'Lowest Price'**
  String get lowestPrice;

  /// No description provided for @remainingWashes.
  ///
  /// In en, this message translates to:
  /// **'{count} Remaining Washes'**
  String remainingWashes(Object count);

  /// No description provided for @washesLeftHint.
  ///
  /// In en, this message translates to:
  /// **'Remaining washes will be activated in the next package'**
  String get washesLeftHint;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndConditions;

  /// No description provided for @submitButton.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitButton;

  /// No description provided for @successMessage.
  ///
  /// In en, this message translates to:
  /// **'Request sent successfully'**
  String get successMessage;

  /// No description provided for @scheduleAppointment.
  ///
  /// In en, this message translates to:
  /// **'Schedule Appointment'**
  String get scheduleAppointment;

  /// No description provided for @shareExperience.
  ///
  /// In en, this message translates to:
  /// **'Share your experience by rating the service'**
  String get shareExperience;

  /// No description provided for @writeCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Would you like to write a comment about the service?'**
  String get writeCommentHint;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// No description provided for @messageHint.
  ///
  /// In en, this message translates to:
  /// **'Write us your inquiry..'**
  String get messageHint;

  /// No description provided for @fillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill out all fields'**
  String get fillAllFields;

  /// No description provided for @dayAndDate.
  ///
  /// In en, this message translates to:
  /// **'Day and Date'**
  String get dayAndDate;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @nextAppointmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Next Appointment'**
  String get nextAppointmentLabel;

  /// No description provided for @setWashScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Wash Schedule'**
  String get setWashScheduleTitle;

  /// No description provided for @organizeScheduleButton.
  ///
  /// In en, this message translates to:
  /// **'Organize Schedule'**
  String get organizeScheduleButton;

  /// No description provided for @saveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// No description provided for @termsAndConditionsContent.
  ///
  /// In en, this message translates to:
  /// **'This policy explains how we collect, use, and protect your personal data.\nWashGo acts as a Data Controller\nregarding the personal data being processed.\nBy providing us with your personal data or using our services, you acknowledge your consent to the collection, processing, and use of your data in accordance with this policy.\nIf you do not agree, please refrain from providing us with your data, bearing in mind that not providing some data may limit our ability to provide our services or respond to your inquiries.'**
  String get termsAndConditionsContent;

  /// No description provided for @packageTitle.
  ///
  /// In en, this message translates to:
  /// **'Golden Wash Package'**
  String get packageTitle;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Product description and package definition Product description and package definition'**
  String get description;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @confirmDeleteAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete the account?'**
  String get confirmDeleteAccountQuestion;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @addCar.
  ///
  /// In en, this message translates to:
  /// **'Add Vehicle'**
  String get addCar;

  /// No description provided for @noCars.
  ///
  /// In en, this message translates to:
  /// **'You have no vehicles'**
  String get noCars;

  /// No description provided for @saveCar.
  ///
  /// In en, this message translates to:
  /// **'Save Vehicle'**
  String get saveCar;

  /// No description provided for @deleteCar.
  ///
  /// In en, this message translates to:
  /// **'Delete Vehicle?'**
  String get deleteCar;

  /// No description provided for @editCar.
  ///
  /// In en, this message translates to:
  /// **'Edit car'**
  String get editCar;

  /// No description provided for @carType.
  ///
  /// In en, this message translates to:
  /// **'Car Type'**
  String get carType;

  /// No description provided for @carSize.
  ///
  /// In en, this message translates to:
  /// **'Car Size'**
  String get carSize;

  /// No description provided for @privateCar.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get privateCar;

  /// No description provided for @publicCar.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get publicCar;

  /// No description provided for @oman.
  ///
  /// In en, this message translates to:
  /// **'Oman'**
  String get oman;

  /// No description provided for @sedan.
  ///
  /// In en, this message translates to:
  /// **'Sedan'**
  String get sedan;

  /// No description provided for @savedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Saved Successfully'**
  String get savedSuccessfully;

  /// No description provided for @vehicles.
  ///
  /// In en, this message translates to:
  /// **'Vehicles'**
  String get vehicles;

  /// No description provided for @subscribeNow.
  ///
  /// In en, this message translates to:
  /// **'Subscribe Now'**
  String get subscribeNow;

  /// No description provided for @orderReview.
  ///
  /// In en, this message translates to:
  /// **'Order Review'**
  String get orderReview;

  /// No description provided for @orderCompletion.
  ///
  /// In en, this message translates to:
  /// **'Order Completion'**
  String get orderCompletion;

  /// No description provided for @error_invalid_otp.
  ///
  /// In en, this message translates to:
  /// **'Invalid OTP'**
  String get error_invalid_otp;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @vat.
  ///
  /// In en, this message translates to:
  /// **'VAT 5%'**
  String get vat;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @writeYourNotesHere.
  ///
  /// In en, this message translates to:
  /// **'Write your notes here'**
  String get writeYourNotesHere;

  /// No description provided for @pleaseLoginFirst.
  ///
  /// In en, this message translates to:
  /// **'Please login first'**
  String get pleaseLoginFirst;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load More'**
  String get loadMore;

  /// No description provided for @monthlyPackage.
  ///
  /// In en, this message translates to:
  /// **'Monthly Package'**
  String get monthlyPackage;

  /// No description provided for @wash.
  ///
  /// In en, this message translates to:
  /// **'Wash'**
  String get wash;

  /// No description provided for @numberOfWashesInThePackage.
  ///
  /// In en, this message translates to:
  /// **'number of washes in the package'**
  String get numberOfWashesInThePackage;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @addToCar.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get addToCar;

  /// No description provided for @deleteOrderConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this order?'**
  String get deleteOrderConfirmation;

  /// No description provided for @emptyCart.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get emptyCart;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
