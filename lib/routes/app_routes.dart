import 'package:get/get.dart';
import 'package:zuvo_landingpage/ui/main/screens/contact/contact.dart';
import 'package:zuvo_landingpage/ui/main/screens/values/values.dart';
import 'routes.dart';
import '../ui/main/screens/home/home.dart';
import '../ui/auth/screens/login/login.dart';
import '../ui/auth/screens/signup/signup.dart';
import '../ui/auth/screens/verfiy-email/verify_email.dart';
import '../ui/auth/screens/forget-pass/forget_pass.dart';

class AppRoutes {
  static final pages = [
    GetPage(name: CustomRoutes.home, page: () => const HomeScreen()),
    GetPage(name: CustomRoutes.login, page: () => const LoginScreen()),
    GetPage(name: CustomRoutes.signup, page: () => const SignUpScreen()),
    GetPage(
        name: CustomRoutes.verifyEmail, page: () => const VerifyEmailScreen()),
    GetPage(
        name: CustomRoutes.forgotPassword,
        page: () => const ForgetPasswordScreen()),
    GetPage(name: CustomRoutes.values, page: () => const ValuesScreen()),
    GetPage(name: CustomRoutes.contact, page: () => const ContactScreen()),
  ];
}
