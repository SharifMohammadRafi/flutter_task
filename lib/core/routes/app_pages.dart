import 'package:flutter_task/core/routes/app_routes.dart';
import 'package:flutter_task/presentation/bindings/forgot_password_flow_binding.dart';
import 'package:flutter_task/presentation/bindings/language_binding.dart';
import 'package:flutter_task/presentation/bindings/location_binding.dart';
import 'package:flutter_task/presentation/bindings/login_binding.dart';
import 'package:flutter_task/presentation/bindings/onboarding_binding.dart';
import 'package:flutter_task/presentation/bindings/register_binding.dart';
import 'package:flutter_task/presentation/bindings/splash_binding.dart';
import 'package:flutter_task/presentation/screens/forgot_password_screen/code_verification_screen.dart';
import 'package:flutter_task/presentation/screens/forgot_password_screen/forgot_password_email_screen.dart';
import 'package:flutter_task/presentation/screens/forgot_password_screen/reset_password_screen.dart';
import 'package:flutter_task/presentation/screens/home/home_screen.dart'; // real home
import 'package:flutter_task/presentation/screens/language_screen/language_screen.dart';
import 'package:flutter_task/presentation/screens/login/login_screen.dart';
import 'package:flutter_task/presentation/screens/onboarding_screen/onboarding_screen.dart';
import 'package:flutter_task/presentation/screens/register/register_screen.dart';
import 'package:flutter_task/presentation/screens/splash/splash_screen.dart';
import 'package:get/get.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterScreen(),
      binding: RegisterBinding(),
    ),
    // forgot pass
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordEmailScreen(),
      binding: ForgotPasswordFlowBinding(),
    ),
    GetPage(
      name: AppRoutes.resetPassword,
      page: () => const ResetPasswordScreen(),
    ),
    GetPage(
      name: AppRoutes.verifyCode,
      page: () => const CodeVerificationScreen(),
    ),
    //home
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: LocationBinding(),
    ),
    //language
    GetPage(
      name: AppRoutes.language,
      page: () => const LanguageScreen(),
      binding: LanguageBinding(),
    ),
  ];
}
