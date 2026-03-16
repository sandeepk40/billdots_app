import 'package:billdot/app/modules/forgotpassword/views/forgot_view.dart';
import 'package:billdot/app/modules/profile/profile_binding.dart';
import 'package:billdot/app/modules/profile/profile_screen.dart';
import 'package:billdot/helper/onboarding.dart';
import 'package:get/get.dart';

import '../../helper/splash_screen.dart';
import '../modules/authentication/bindings/authentication_binding.dart';
import '../modules/authentication/views/authentication_view.dart';
import '../modules/bottombar/bindings/bottombar_binding.dart';
import '../modules/bottombar/views/bottombar_view.dart';
import '../modules/cartlist/bindings/cartlist_binding.dart';
import '../modules/cartlist/views/cartlist_view.dart';
import '../modules/cashscreen/bindings/cashscreen_binding.dart';
import '../modules/cashscreen/views/cashscreen_view.dart';
import '../modules/forgotpassword/bindings/forgot_binding.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/loanscreen/bindings/loanscreen_binding.dart';
import '../modules/loanscreen/views/loanscreen_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/orderconfirmation/bindings/orderconfirmation_binding.dart';
import '../modules/orderconfirmation/views/orderconfirmation_view.dart';
import '../modules/otpscreen/bindings/otpscreen_binding.dart';
import '../modules/otpscreen/views/otpscreen_view.dart';
import '../modules/register/bindings/register_binding.dart';
import '../modules/register/views/register_view.dart';
import '../modules/scanpage/bindings/scanpage_binding.dart';
import '../modules/scanpage/views/scanpage_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.FORGOTPASSWORD,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: _Paths.AUTHENTICATION,
      page: () => const AuthenticationView(),
      binding: AuthenticationBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => const OnboardingScreen(),
    ),
    GetPage(
      name: _Paths.SCANPAGE,
      page: () => const ScanpageView(),
      binding: ScanpageBinding(),
    ),
    GetPage(
      name: _Paths.ORDERCONFIRMATION,
      page: () => const OrderconfirmationView(),
      binding: OrderconfirmationBinding(),
    ),
    GetPage(
      name: _Paths.LOANSCREEN,
      page: () => const LoanscreenView(),
      binding: LoanscreenBinding(),
    ),
    GetPage(
      name: _Paths.OTPSCREEN,
      page: () => const OtpscreenView(),
      binding: OtpscreenBinding(),
    ),
    GetPage(
      name: _Paths.CASHSCREEN,
      page: () => const CashscreenView(),
      binding: CashscreenBinding(),
    ),
    GetPage(
      name: _Paths.CARTLIST,
      page: () => const CartlistView(),
      binding: CartlistBinding(),
    ),
    GetPage(
      name: _Paths.BOTTOMBAR,
      page: () => const BottombarView(),
      binding: BottombarBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => ProfileScreen(),
      binding: ProfileBinding(),
    ),
  ];
}
