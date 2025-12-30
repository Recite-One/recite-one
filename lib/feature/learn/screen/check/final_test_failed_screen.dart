import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/route/route.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/const/icons_path.dart';
import '../../../../core/const/token_key.dart';
import '../../../../core/global_widget/custom_appbar.dart';
import '../../../../core/global_widget/custom_submit_button.dart';
import '../../../../core/global_widget/custom_text.dart';
import '../../../../core/helper/shared_preferences_helper.dart';
import '../../controller/get_certificate_controller.dart';
import 'package:get/get.dart';

class FinalTestFailedScreen extends StatelessWidget {
  FinalTestFailedScreen({super.key});

  final controller = Get.put(GetCertificateController());

  @override
  Widget build(BuildContext context) {
    final prefs = SharedPreferencesHelper();
    final name = prefs.getString(TokenKey.name);
    return Scaffold(
      appBar: CustomAppBar(
        title: "",
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: (16)),
          child: Icon(Icons.arrow_back_ios, size: getHeight(28)),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
              child: Column(
                children: [
                  SizedBox(height: getHeight(1)),

                  Align(
                    alignment: Alignment.center,
                    child: Image.asset(
                      IconsPath.beginnerB,
                      height: getHeight(122),
                      width: getWidth(122),
                    ),
                  ),
                  SizedBox(height: getHeight(36)),

                  /// المستوى المبتدئ أ1
                  CustomText(
                    text: "المستوى المبتدئ",
                    color: AppColors.primaryTextColor,
                    fontWeight: FontWeight.w600,
                    fontSize: getWidth(32),
                  ),

                  SizedBox(height: getHeight(8)),

                  /// RichText (multiple styles)
                  Text.rich(
                    TextSpan(
                      text: "لقد حصلت على ",
                      style: TextStyle(
                        color: AppColors.primaryTextColor,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                      children: [
                        TextSpan(
                          text: "65 من 100 ",
                          style: TextStyle(
                            color: AppColors.primaryTextColor,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(
                          text: "في اختبار المستوى المبتدئ من رواية ورش عن نافع.",
                          style: TextStyle(
                            color: AppColors.primaryTextColor,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl, // 🔹 RTL text
                  ),

                  SizedBox(height: getHeight(46)),

                  Container(
                    alignment: Alignment.center,
                    child: CustomText(
                      text: " جهد محمود $name! ",
                      color: AppColors.primaryTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(26),
                      textDirection: TextDirection.rtl,
                    ),
                  ),

                  SizedBox(height: getHeight(32)),

                  Container(
                    alignment: Alignment.topRight,
                    margin: EdgeInsets.only(left: 30),

                    child: CustomText(
                      text:
                          "لم تجتز الاختبار، يمكنك المحاولة مرة أخرى بعد أسبوع.",
                      color: AppColors.primaryTextColor,
                      fontWeight: FontWeight.w500,
                      textAlign: TextAlign.center,
                      fontSize: getWidth(24),
                      textDirection: TextDirection.rtl,
                    ),
                  ),


                  SizedBox(height: getHeight(40)),

                  CustomSubmitButton(
                    text: "تابع",
                    onTap: () {
                   Get.offAllNamed(AppRoutes.navBarScreen);

                    },
                  ),

                  SizedBox(height: getHeight(24)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
