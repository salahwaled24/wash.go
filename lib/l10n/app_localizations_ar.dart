// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get hello => 'مرحبا';

  @override
  String get error_unexpected => 'حدث خطأ غير متوقع';

  @override
  String get error_invalid_password => 'كلمة المرور غير صحيحة';

  @override
  String get error_invalid_credentials => 'بيانات الدخول غير صحيحة';

  @override
  String get error_user_not_found => 'المستخدم غير موجود';

  @override
  String get error_unauthorized => 'غير مصرح لك';

  @override
  String get error_account_suspended => 'تم إيقاف الحساب';

  @override
  String get error_connection_timeout => 'انتهت مهلة الاتصال، حاول مرة أخرى';

  @override
  String get error_send_timeout => 'استغرق إرسال الطلب وقتًا طويلاً';

  @override
  String get error_receive_timeout => 'الخادم يستغرق وقتًا طويلاً في الرد';

  @override
  String get error_bad_certificate => 'فشل الاتصال الآمن';

  @override
  String get error_no_internet => 'لا يوجد اتصال بالإنترنت';

  @override
  String get error_connection_error => 'تعذر الوصول إلى الخادم';

  @override
  String get error_ssl_failed => 'فشل الاتصال الآمن (SSL)';

  @override
  String get phoneNumber => 'رقم الجوال';

  @override
  String get password => 'كلمة المرور';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get forgetPassword => 'نسيت كلمة المرور';

  @override
  String get error => 'خطأ';

  @override
  String get ok => 'حسناً';

  @override
  String get pleaseEnterYourPhoneNumber => 'يرجى إدخال رقم الجوال';

  @override
  String get pleaseEnterYourPassword => 'يرجى إدخال كلمة المرور';

  @override
  String get pleaseEnterYourFullName => 'يرجي ادخال الاسم';

  @override
  String get pleasEnterYourEmail => 'يرجي ادخال البريد الالكتروني';

  @override
  String get passwordMustBeAtLeast8Characters =>
      'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get enterYourPhone => 'أدخل رقم الجوال';

  @override
  String get enterYourPassword => 'أدخل كلمة المرور';

  @override
  String get reenterYourPassword => 'أعد إدخال كلمة المرور';

  @override
  String get restartPassword => 'استعادة كلمة المرور';

  @override
  String get next => 'التالي';

  @override
  String get verifyYourPhone => 'التحقق من رقم الجوال';

  @override
  String get enterVerifyCode => 'أدخل كود التحقق';

  @override
  String get verify => 'تحقق';

  @override
  String get passwordIsChangedSuccessfully => 'تك تغيير كلمة المرور بنجاح';

  @override
  String get passwordIsNotMatched => 'كلمة المرور غير متطابقة';

  @override
  String get dailyBookings => 'الحجوزات اليومية';

  @override
  String get todaySummary => 'ملخص اليوم';

  @override
  String get yourAccount => 'حسابك';

  @override
  String get retry => 'اعادة المحاولة';

  @override
  String get noReservationYet => 'لا توجد حجوزات حتي الان';

  @override
  String get setting => 'الاعدادات';

  @override
  String get pleaseAllowTheAppToAccessYourLocationFromYourDeviceSettings =>
      'يرجى السماح للتطبيق بالوصول للموقع من إعدادات الجهاز';

  @override
  String get numberOfUpcomingBookings => 'عدد الحجوزات القادمة';

  @override
  String get numberOfReservationsToday => 'عدد الحجوزات اليومية';

  @override
  String get upcomingBookings => 'الحجوزات القادمة';

  @override
  String get theDataHasBeenUpdatedSuccessfully => 'تم تحديث البيانات بنجاح';

  @override
  String get updateData => 'تعديل البيانات ';

  @override
  String get active => 'فعال';

  @override
  String get inactive => 'غير فعال';

  @override
  String get sure => 'تاكيد';

  @override
  String get cancel => 'الغاء';

  @override
  String get orderNo => 'رقم الطلب';

  @override
  String get changeStatus => 'تغيير الحالة';

  @override
  String get areYouSureYouWantToChangeTheStatus =>
      'هل أنت متأكد أنك تريد تغيير الحالة؟';

  @override
  String get inRoad => 'في الطريق';

  @override
  String get washing => 'جاري الغسيل';

  @override
  String get completed => 'مكتمل';

  @override
  String get startService => 'بداية الخدمة';

  @override
  String get startWashing => 'بداية الغسيل';

  @override
  String get endWashing => 'نهاية الغسيل';

  @override
  String get completedService => 'خدمة مكتملة';

  @override
  String get detailsOrder => 'تفاصيل الطلب';

  @override
  String get orderNotes => 'ملاحظات الطلب';

  @override
  String get updateOrder => 'تحديث الطلب';

  @override
  String get attachPhotos => 'ارفاق الصور';

  @override
  String get sentSuccessfully => 'تم الارسال بنجاح';

  @override
  String get areYouFacingProblem => 'هل تواجة مشكله؟';

  @override
  String get send => 'ارسال';

  @override
  String get noProblemTypesAreAvailable => 'لا توجد أنواع مشاكل متاحة';

  @override
  String get anErrorOccurredWhileLoadingProblems =>
      'حدث خطأ أثناء تحميل المشاكل';

  @override
  String get typeTheReason => 'اكتب سبب المشكلة';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get areYouSureYouWantToLogout => 'هل انت متاكد من تسجيل الخروج؟';

  @override
  String get thePhoneNumberMustBe10DigitsLong =>
      'رقم الجوال يجب أن يكون 10 أرقام عند البدء بـ 0';

  @override
  String get thePhoneNumberMustBe9Digits => 'رقم الجوال يجب أن يكون 9 أرقام';

  @override
  String get onboardingTitle => 'جايين نضبطك';

  @override
  String get onboardingSubtitle => 'فريق متخصص في غسيل السيارات';

  @override
  String get previous => 'السابق';

  @override
  String get guestLogin => 'الدخول كـ زائر';

  @override
  String get newRegister => 'تسجيل جديد';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get email => 'البريد الالكتروني';

  @override
  String get agreeToTerms => 'الموافقة على الشروط والاحكام';

  @override
  String get myVehicles => 'مركباتي';

  @override
  String get subscriptionsTab => 'الاشتراكات';

  @override
  String get currentSubscriptions => 'الاشتراكات الحالية';

  @override
  String get previousSubscriptions => 'الاشتراكات السابقة';

  @override
  String get noVehiclesFound => 'لا توجد مركبات لديك';

  @override
  String get addVehicle => 'إضافة مركبة';

  @override
  String get home => 'الرئيسية';

  @override
  String get welcome => 'مرحباً بك';

  @override
  String get helloGreeting => 'مرحبًا 👋';

  @override
  String get tryTrialWash => 'جرب غسيلك التجريبي واستمتع';

  @override
  String get tryNow => 'جرب الآن';

  @override
  String get packages => 'الباقات';

  @override
  String get searchHere => 'ابحث هنا';

  @override
  String get awesomeWashPackage => 'باقة الـ غسيل الرهيبة';

  @override
  String get price => 'السعر';

  @override
  String get packageDescriptionPlaceholder =>
      'وصف للمنتج ووصف تعريفي للباقة يوضح تفاصيل الخدمة';

  @override
  String get washProcess => 'عملية غسيل';

  @override
  String get renewPackage => 'تجديد الباقة';

  @override
  String get ratePackage => 'تقييم الباقة';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get mySubscriptions => 'اشتراكاتي';

  @override
  String get help => 'المساعدة';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get menu => 'القائمة';

  @override
  String get filter => 'فلترة';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get topRated => 'الأعلى تقييماً';

  @override
  String get highestPrice => 'الأعلى سعراً';

  @override
  String get lowestPrice => 'الأقل سعراً';

  @override
  String remainingWashes(Object count) {
    return '$count غسلات متبقية';
  }

  @override
  String get washesLeftHint => 'الغسلات المتبقية سيتم تفعيلها بالباقة القادمة';

  @override
  String get contactUs => 'تواصل معنا';

  @override
  String get termsAndConditions => 'الشروط والاحكام';

  @override
  String get submitButton => 'إرسال';

  @override
  String get successMessage => 'تم إرسال الطلب بنجاح';

  @override
  String get scheduleAppointment => 'جدولة الموعد';

  @override
  String get shareExperience => 'شاركنا تجربتك بتقييم الخدمة';

  @override
  String get writeCommentHint => 'حابب تكتب لنا تعليق عن الخدمة؟';

  @override
  String get rating => 'التقييم';

  @override
  String get subject => 'الموضوع';

  @override
  String get messageHint => 'اكتب لنا .. استفسارك';

  @override
  String get fillAllFields => 'الرجاء تعبئة جميع الحقول';

  @override
  String get dayAndDate => 'اليوم والتاريخ';

  @override
  String get continueButton => 'متابعة';

  @override
  String get nextAppointmentLabel => 'موعدك القادم';

  @override
  String get setWashScheduleTitle => 'حدد موعد الغسلات';

  @override
  String get organizeScheduleButton => 'تنظيم الجدولة';

  @override
  String get saveButton => 'حفظ';

  @override
  String get termsAndConditionsContent =>
      'توضح هذه السياسة كيفية جمع بياناتك الشخصية واستخدامها وحمايتها.\nتعمل إيزاك بصفتها مدير بيانات (Data Controller)\nفيما يتعلق بالبيانات الشخصية التي تتم معالجتها.\nبقيامك بتزويدنا ببياناتك الشخصية أو باستخدامك لخدماتنا، فإنك تقرّ بموافقتك على جمع ومعالجة واستخدام بياناتك وفقاً لهذه السياسة.\nوفي حال عدم موافقتك، يرجى الامتناع عن تزويدنا ببياناتك، مع العلم أن عدم تقديم بعض البيانات قد يحد من قدرتنا على تقديم خدماتنا أو الرد على استفساراتك.';

  @override
  String get packageTitle => 'باقة الغسيل الذهبية';

  @override
  String get description =>
      'وصف المنتج ووصف تعريفي الباقة ووصف المنتج ووصف تعريفي الباقة';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get editProfile => 'تعديل البيانات';

  @override
  String get confirmDeleteAccountQuestion => 'هل تود حذف الحساب ؟';

  @override
  String get confirm => 'تأكيد';

  @override
  String get addCar => 'إضافة مركبة';

  @override
  String get noCars => 'لا توجد مركبات لديك';

  @override
  String get saveCar => 'حفظ المركبة';

  @override
  String get deleteCar => 'حذف المركبة؟';

  @override
  String get editCar => 'تعديل المركبة';

  @override
  String get carType => 'نوع السيارة';

  @override
  String get carSize => 'حجم السيارة';

  @override
  String get privateCar => 'خاص';

  @override
  String get publicCar => 'عام';

  @override
  String get oman => 'عُمان';

  @override
  String get sedan => 'سيدان';

  @override
  String get savedSuccessfully => 'تم الحفظ بنجاح';

  @override
  String get vehicles => 'المركبات';

  @override
  String get subscribeNow => 'اشترك الآن';

  @override
  String get orderReview => 'مراجعة الطلب';

  @override
  String get orderCompletion => 'إتمام الطلب';

  @override
  String get error_invalid_otp => 'رمز التحقق غير صحيح';

  @override
  String get services => 'الخدمات';

  @override
  String get vat => 'ضريبة القيمة المضافة 5%';

  @override
  String get total => 'الإجمالي';

  @override
  String get writeYourNotesHere => 'أكتب هنا ملاحظاتك';

  @override
  String get pleaseLoginFirst => 'قم بتسجيل الدخول اولا';

  @override
  String get loadMore => 'تحميل المزيد';

  @override
  String get monthlyPackage => 'باقة شهرية';

  @override
  String get wash => 'غسلة';

  @override
  String get numberOfWashesInThePackage => 'عدد الغسلات في الباقة';

  @override
  String get changeLanguage => 'تغيير اللغة';

  @override
  String get cart => 'العربة';

  @override
  String get addToCar => 'اضف إلى العربة';

  @override
  String get deleteOrderConfirmation => 'هل أنت متأكد من حذف هذا الطلب؟';

  @override
  String get emptyCart => 'عربة التسوق فارغة';
}
