import 'package:get/get_navigation/get_navigation.dart';
import 'package:najwa_brighach/feature/profile/setting/screen/privacy_policy_screen.dart';
import 'package:najwa_brighach/feature/profile/setting/screen/settings_screen.dart';
import 'package:najwa_brighach/feature/splash/presentations/screens/splash_screen.dart';

import '../../feature/auth/rg_onboarding/screen/rg_onboarding_screen.dart';
import '../../feature/auth/rg_onboarding/widget/set_daily_study_widget.dart';
import '../../feature/auth/screen/forgot_password_screen.dart';
import '../../feature/auth/screen/reset_password_screen.dart';
import '../../feature/auth/screen/sign_in_screen.dart';
import '../../feature/auth/screen/sign_up_screen.dart';
import '../../feature/auth/screen/varify_code_screen.dart';
import '../../feature/learn/additional_screen/screen/started_steak_screen.dart';
import '../../feature/learn/additional_screen/screen/today_challenges_screen.dart';
import '../../feature/learn/binding/learn_binding.dart';
import '../../feature/learn/onboarding/onboarding_learn_first.dart';
import '../../feature/learn/test_skill_check_point/screen/check_point_passed_screen.dart';
import '../../feature/nav_bar/screen/nav_bar_screen.dart';
import '../../feature/onboarding/screen/first_onboarding_screen.dart';
import '../../feature/profile/setting/binding/setting_binding.dart';
import '../../feature/profile/setting/screen/about_screen.dart';
import '../../feature/profile/setting/screen/change_password_screen.dart';
import '../../feature/profile/setting/screen/edit_profile_screen.dart';
import '../../feature/profile/setting/screen/favorite_questions_screen.dart';
import '../../feature/profile/setting/screen/term_of_service_screen.dart';

class AppRoutes {
  static const String splashScreen = "/";
  static const String onboardingScreen = "/onboardingScreen";
  static const String lessonSelectScreen = "/lessonSelectScreen";
  static const String signInScreen = "/signInScreen";
  static const String forgotPasswordScreen = "/forgotPasswordScreen";
  static const String signUpScreen = "/signUpScreen";
  static const String selectRoleScreen = "/selectRoleScreen";
  static const String varifyCodeScreen = "/varifyCodeScreen";
  static const String resetPasswordScreen = "/resetPasswordScreen";
  static const String setDailyStudyScreen = "/setDailyStudyScreen";
  static const String onboardingChoosingScreen = "/onboardingChoosingScreen";
  static const String navBarScreen = "/navBarScreen";
  static const String settingsScreen = "/settingsScreen";
  static const String changePassword = "/changePassword";
  static const String termOfServiceScreen = "/termOfServiceScreen";
  static const String editeProfileScreen = "/editeProfileScreen";
  static const String aboutScreen = "/aboutScreen";
  static const String privacyPolicyScreen = "/privacyPolicyScreen";
  static const String favoriteQuestionsScreen = "/favoriteQuestionsScreen";
  static const String finalTestScreen = "/finalTestScreen";
  static const String getCertificateScreen = "/getCertificateScreen";
  static const String onboardingScreen1 = "/onboardingScreen1";
  static const String onboardingLearnFirst = "/onboardingLearnFirst";
  static const String todayChallengesScreen = "/todayChallengesScreen";
  static const String startedSteakScreen = "/startedSteakScreen";
  static const String checkPointPassedScreen = "/checkPointPassedScreen";

  static List<GetPage> routes = [
    GetPage(
      name: splashScreen,
      page: () => SplashScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: onboardingScreen,
      page: () => OnboardingScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: signInScreen,
      page: () => SignInScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: forgotPasswordScreen,
      page: () => ForgotPasswordScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: signUpScreen,
      page: () => SignUpScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: onboardingChoosingScreen,
      page: () => OnboardingChoosingScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: varifyCodeScreen,
      page: () => VarifyCodeScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: resetPasswordScreen,
      page: () => ResetPasswordScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: setDailyStudyScreen,
      page: () => SetDailyStudyScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: navBarScreen,
      page: () => NavBarScreen(),
      transition: Transition.leftToRight,
      binding: LearnBinding(),
    ),
    GetPage(
      name: checkPointPassedScreen,
      page: () => CheckPointPassedScreen(lessonId: "",),
      transition: Transition.leftToRight,
      binding: LearnBinding(),
    ),

    GetPage(
      name: settingsScreen,
      page: () => SettingsScreen(),
      transition: Transition.leftToRight,
      binding: SettingBinding(),
    ),

    GetPage(
      name: changePassword,
      page: () => ChangePassword(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: termOfServiceScreen,
      page: () => TermOfServiceScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: editeProfileScreen,
      page: () => EditProfileScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: aboutScreen,
      page: () => AboutScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: privacyPolicyScreen,
      page: () => PrivacyPolicyScreen(),
      transition: Transition.leftToRight,
    ),
    GetPage(
      name: favoriteQuestionsScreen,
      page: () => FavoriteQuestionsScreen(),
      transition: Transition.leftToRight,
      binding: SettingBinding(),
    ),

    GetPage(
      name: todayChallengesScreen,
      page: () => TodayChallengesScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: startedSteakScreen,
      page: () => StartedSteakScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: startedSteakScreen,
      page: () => StartedSteakScreen(),
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: onboardingScreen1,
      page: () => OnboardingScreen(),
      transition: Transition.leftToRight,
    ),
    GetPage(
      name: onboardingLearnFirst,
      page: () => OnboardingLearnFirst(),
      transition: Transition.leftToRight,
    ),
  ];
}
