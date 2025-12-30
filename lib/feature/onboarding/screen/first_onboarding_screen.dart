import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/core/route/route.dart';

import '../../../core/const/app_sizes.dart';
import 'onboarding_what_learn.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height, // ✅ makes full-screen gradient
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.primaryColor,
                const Color(0xFF2aa0ea),
                const Color(0xFF8659E9),
              ],
              stops: const [0.0, 0.7, 1.0], // ✅ fixed stop range (0–1)
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: getHeight(100)),
                Center(
                  child: Image.asset(
                    IconsPath.logo,
                    height: getWidth(170),
                    width: getWidth(213),
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: getHeight(14)),
                Center(
                  child: Image.asset(
                    IconsPath.textIcon,
                    height: getHeight(163),
                    width: getWidth(263),
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: getHeight(20)),
                CustomText(
                  textAlign: TextAlign.center,
                  text: " …مِن مُبْتَدِئ إِلى مُتْقِن",
                  color: Colors.white,
                  fontSize: getWidth(34),
                  fontWeight: FontWeight.w700,
                ),
                CustomText(
                  textAlign: TextAlign.center,
                  text: " في بِضع دقائق يوميًا",
                  color: Colors.white,
                  fontSize: getWidth(36),
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: getHeight(80)),
                CustomSubmitButton(
                  fontSize: getWidth(18),
                  text: " ابْدَأ التَّعَلُّم",
                  textColor: AppColors.primaryColor8C2,
                  onTap: () => Get.to(OnboardingWhatLearn()),
                  bgColor: AppColors.white,
                  border: AppColors.white,
                  radius: 20,
                ),
                SizedBox(height: getHeight(24)),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '  هل لديك حساب؟',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: getWidth(16),
                        ),
                      ),
                      TextSpan(
                        text: ' سجّل الدخول ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: getWidth(16),
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                          decorationThickness: 2,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.toNamed(AppRoutes.signInScreen);
                          },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: getHeight(40)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
