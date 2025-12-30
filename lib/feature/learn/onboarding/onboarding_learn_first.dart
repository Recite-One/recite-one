import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';

import '../../../core/const/app_sizes.dart';
import '../../../core/route/route.dart';

class OnboardingLearnFirst extends StatefulWidget {
  const OnboardingLearnFirst({super.key});

  @override
  State<OnboardingLearnFirst> createState() => _OnboardingLearnFirstState();
}

class _OnboardingLearnFirstState extends State<OnboardingLearnFirst> {

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      Get.offAllNamed(AppRoutes.navBarScreen);
    });
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: AppColors.primaryColor),
        child: Center(
          child: Image.asset(
            IconsPath.logo,
            height: getHeight(317),
            width: getWidth(289),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
