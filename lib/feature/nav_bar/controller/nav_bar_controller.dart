import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';

import '../../learn/screen/learn_screen.dart';
import '../../profile/screen/profile_screen.dart';
import '../../review/screen/review_screen.dart';
import '../../share_app/screen/share_app_screen.dart';

class NavBarController extends GetxController {
  final selectedIndex = 1.obs;

  int get currentIndex => selectedIndex.value;

  void changeIndex(int index) {
    if (index >= 0 && index < screens.length) {
      selectedIndex.value = index;
    }
  }

  final List<Widget> screens = [
    ShareAppScreen(),
    LearnScreen(),

    ReviewScreen(),

    ProfileScreen(),
  ];

  final List<String> labels = const [
    'شارك التطبيق',
    'تعلّم',
    'مراجعة',
    "حسابي",
  ];

  final List<Image> activeIcons = [
    Image.asset(
      IconsPath.shareA,
      height: getHeight(24),
      width: getWidth(35),
      color: AppColors.primaryColor,
    ),
    Image.asset(IconsPath.learnA, height: getHeight(35), width: getWidth(40)),
    Image.asset(IconsPath.reviewA, height: getHeight(35), width: getWidth(28)),
    Image.asset(IconsPath.meA, height: getHeight(35), width: getWidth(40)),
  ];

  final List<Image> inActiveIcons = [
    Image.asset(IconsPath.share, height: getHeight(35), width: getWidth(24)),
    Image.asset(IconsPath.learn, height: getHeight(35), width: getWidth(32)),
    Image.asset(IconsPath.review, height: getHeight(35), width: getWidth(28)),
    Image.asset(IconsPath.profile1, height: getHeight(35), width: getWidth(40)),
  ];




  @override
  void onInit() {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ));
    super.onInit();
  }

}
