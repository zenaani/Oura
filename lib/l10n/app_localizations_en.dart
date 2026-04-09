// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Oura';

  @override
  String get welcome => 'Welcome !';

  @override
  String get signInSubtitle => 'Sign in to continue';

  @override
  String get username => 'Username';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get signIn => 'Sign in';

  @override
  String get alreadyHaveAccount => 'Already have an account? ';

  @override
  String get newUser => 'New User? ';

  @override
  String get register => 'Register';

  @override
  String get or => 'Or';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get usernameRequired => 'Username is required';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get hello => 'Hello !';

  @override
  String get createAccount => 'Create your account';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get email => 'Email';

  @override
  String get signUp => 'Sign Up';

  @override
  String get firstNameRequired => 'First name is required';

  @override
  String get lastNameRequired => 'Last name is required';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get login => 'Login';

  @override
  String get homeTitle => 'Oura';

  @override
  String get ouraStore => 'Oura Store';

  @override
  String get categories => 'Categories';

  @override
  String get noProductsFound => 'No products found.';

  @override
  String get failedToLoadProducts => 'Failed to load products';

  @override
  String get limitItemsPerPage => 'Limit items per page';

  @override
  String nItems(int count) {
    return '$count items';
  }

  @override
  String get myCart => 'My Cart';

  @override
  String get yourCartIsEmpty => 'Your cart is empty';

  @override
  String get emptyCartSubtitle =>
      'Looks like you haven\'t added\nanything yet.';

  @override
  String get startShopping => 'Start Shopping';

  @override
  String get total => 'Total:';

  @override
  String checkout(int count) {
    return 'Checkout ($count items)';
  }

  @override
  String get retry => 'Retry';

  @override
  String get failedToLoadCart => 'Failed to load cart.';

  @override
  String get category => 'Category';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String addedToCart(String title) {
    return '$title added to cart!';
  }

  @override
  String get goToCart => 'Go to Cart';

  @override
  String get contactInformation => 'Contact Information';

  @override
  String get phone => 'Phone';

  @override
  String get location => 'Location';

  @override
  String get appSettings => 'App Settings';

  @override
  String get language => 'Language';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية (Arabic)';

  @override
  String get darkTheme => 'Dark Theme';

  @override
  String get lightTheme => 'Light Theme';

  @override
  String get logOut => 'Log out';

  @override
  String get checkoutTitle => 'Checkout';

  @override
  String totalToPay(String total) {
    return 'Total to Pay: \$$total';
  }

  @override
  String get securePaymentGateway =>
      'This is a secure, simulated payment gateway.';

  @override
  String get confirmAndPayNow => 'Confirm & Pay Now';

  @override
  String get paymentSuccessful => 'Payment Successful!';

  @override
  String get redirectingToHome => 'Redirecting to home...';

  @override
  String get noConnection => 'No Connection - Viewing Offline Data';

  @override
  String get onboardingTitle1 => 'Discover Great Products';

  @override
  String get onboardingSubtitle1 =>
      'Find everything you need at unbeatable prices securely curated exclusively for you.';

  @override
  String get onboardingTitle2 => 'Fast Delivery Networking';

  @override
  String get onboardingSubtitle2 =>
      'Lightning speeds organically delivering goods directly onto your doorstep automatically.';

  @override
  String get onboardingTitle3 => 'Secure Payment Pipeline';

  @override
  String get onboardingSubtitle3 =>
      'Safeguard your entire lifecycle natively preventing malicious hardware exploits globally.';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get Started';

  @override
  String get navHome => 'Home';

  @override
  String get navSearch => 'Search';

  @override
  String get navCategory => 'Category';

  @override
  String get navCart => 'Cart';

  @override
  String get navSettings => 'Settings';

  @override
  String get failedToLoadProductDetails => 'Failed to load product details.';

  @override
  String get specifications => 'Specifications';

  @override
  String get weight => 'Weight';

  @override
  String get dimensions => 'Dimensions';

  @override
  String get warranty => 'Warranty';

  @override
  String get shipping => 'Shipping';

  @override
  String get returns => 'Returns';

  @override
  String get viewMore => 'View More';

  @override
  String get viewLess => 'View Less';

  @override
  String get ratingAndReviews => 'Rating and Reviews';

  @override
  String get noReviewsYet => 'No reviews yet.';

  @override
  String get reviews => 'reviews';

  @override
  String nStar(int count) {
    return '$count Star';
  }

  @override
  String get search => 'Search';
}
