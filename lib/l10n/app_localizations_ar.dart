// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'أورا';

  @override
  String get welcome => '!مرحباً';

  @override
  String get signInSubtitle => 'سجّل دخولك للمتابعة';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get password => 'كلمة المرور';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟ ';

  @override
  String get newUser => 'مستخدم جديد؟ ';

  @override
  String get register => 'سجل الآن';

  @override
  String get or => 'أو';

  @override
  String get continueWithGoogle => 'المتابعة مع جوجل';

  @override
  String get continueWithApple => 'المتابعة مع آبل';

  @override
  String get usernameRequired => 'اسم المستخدم مطلوب';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get hello => '!مرحباً';

  @override
  String get createAccount => 'أنشئ حسابك';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get lastName => 'اسم العائلة';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get firstNameRequired => 'الاسم الأول مطلوب';

  @override
  String get lastNameRequired => 'اسم العائلة مطلوب';

  @override
  String get emailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get homeTitle => 'أورا';

  @override
  String get ouraStore => 'متجر أورا';

  @override
  String get categories => 'الفئات';

  @override
  String get noProductsFound => 'لم يتم العثور على منتجات.';

  @override
  String get failedToLoadProducts => 'فشل تحميل المنتجات';

  @override
  String get limitItemsPerPage => 'عدد العناصر في الصفحة';

  @override
  String nItems(int count) {
    return '$count عناصر';
  }

  @override
  String get myCart => 'سلة التسوق';

  @override
  String get yourCartIsEmpty => 'سلة التسوق فارغة';

  @override
  String get emptyCartSubtitle => 'يبدو أنك لم تضف\nأي شيء بعد.';

  @override
  String get startShopping => 'ابدأ التسوق';

  @override
  String get total => 'المجموع:';

  @override
  String checkout(int count) {
    return 'الدفع ($count عناصر)';
  }

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get failedToLoadCart => 'فشل تحميل السلة.';

  @override
  String get category => 'الفئة';

  @override
  String get addToCart => 'أضف إلى السلة';

  @override
  String addedToCart(String title) {
    return 'تمت إضافة $title إلى السلة!';
  }

  @override
  String get goToCart => 'اذهب إلى السلة';

  @override
  String get contactInformation => 'معلومات الاتصال';

  @override
  String get phone => 'الهاتف';

  @override
  String get location => 'الموقع';

  @override
  String get appSettings => 'إعدادات التطبيق';

  @override
  String get language => 'اللغة';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية (Arabic)';

  @override
  String get darkTheme => 'الوضع الداكن';

  @override
  String get lightTheme => 'الوضع الفاتح';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get checkoutTitle => 'الدفع';

  @override
  String totalToPay(String total) {
    return 'المبلغ المطلوب: \$$total';
  }

  @override
  String get securePaymentGateway => 'هذه بوابة دفع آمنة ومحاكاة.';

  @override
  String get confirmAndPayNow => 'تأكيد والدفع الآن';

  @override
  String get paymentSuccessful => '!تمت عملية الدفع بنجاح';

  @override
  String get redirectingToHome => '...جاري التحويل إلى الصفحة الرئيسية';

  @override
  String get noConnection => 'لا يوجد اتصال - عرض البيانات دون اتصال';

  @override
  String get onboardingTitle1 => 'اكتشف منتجات رائعة';

  @override
  String get onboardingSubtitle1 =>
      'اعثر على كل ما تحتاجه بأسعار لا تُقاوم مختارة خصيصاً لك.';

  @override
  String get onboardingTitle2 => 'توصيل سريع';

  @override
  String get onboardingSubtitle2 =>
      'سرعات خاطفة لتوصيل البضائع مباشرة إلى باب منزلك تلقائياً.';

  @override
  String get onboardingTitle3 => 'نظام دفع آمن';

  @override
  String get onboardingSubtitle3 =>
      'احمِ بياناتك بالكامل مع منع الاستغلال الضار على مستوى العالم.';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navSearch => 'يبحث';

  @override
  String get navCategory => 'الفئات';

  @override
  String get navCart => 'السلة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get failedToLoadProductDetails => 'فشل تحميل تفاصيل المنتج.';

  @override
  String get specifications => 'المواصفات';

  @override
  String get weight => 'الوزن';

  @override
  String get dimensions => 'الأبعاد';

  @override
  String get warranty => 'الضمان';

  @override
  String get shipping => 'الشحن';

  @override
  String get returns => 'سياسة الإرجاع';

  @override
  String get viewMore => 'عرض المزيد';

  @override
  String get viewLess => 'عرض أقل';

  @override
  String get ratingAndReviews => 'التقييمات والمراجعات';

  @override
  String get noReviewsYet => 'لا توجد مراجعات بعد.';

  @override
  String get reviews => 'مراجعات';

  @override
  String nStar(int count) {
    return '$count نجمة';
  }

  @override
  String get search => 'بحث';
}
