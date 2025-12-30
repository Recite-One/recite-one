import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/route/route.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/const/token_key.dart';
import '../../../core/global_widget/custom_appbar.dart';
import '../../../core/global_widget/custom_submit_button.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../../core/helper/shared_preferences_helper.dart';
import '../../start_and_end_time/star_end_time.dart';
import '../controller/get_certificate_controller.dart';

class NotGetCertificateScreen extends StatelessWidget {
  final String percentage;
  NotGetCertificateScreen({super.key, required this.percentage});

  final controller = Get.put(GetCertificateController());
  final timeStatusController = Get.put(TimeStatus());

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
                  SizedBox(height: getHeight(8)),

                  /// RichText (multiple styles)
                  ///
                  Text.rich(
                    TextSpan(
                      text: "لقد حصلت على",
                      style: TextStyle(
                        color: AppColors.primaryTextColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                      children: [
                        TextSpan(
                          text: " ${percentage} ",
                          style: TextStyle(
                            color: AppColors.primaryTextColor,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(
                          text: "من ",
                          style: TextStyle(
                            color: AppColors.primaryTextColor,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        TextSpan(
                          text: "100 ",
                          style: TextStyle(
                            color: AppColors.primaryTextColor,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(
                          text:
                              "في اختبار المستوى المبتدئ من رواية ورش عن نافع. ",
                          style: TextStyle(
                            color: AppColors.primaryTextColor,
                            fontSize: 24,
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
                      text: "جهد محمود $name!",
                      color: AppColors.primaryTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(26),
                      textDirection: TextDirection.rtl,
                    ),
                  ),

                  SizedBox(height: getHeight(22)),

                  Container(
                    alignment: Alignment.center,
                    child: CustomText(
                      text:
                          "لم تجتز الاختبار، يمكنك المحاولة مرة أخرى بعد أسبوع.",
                      color: AppColors.primaryTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(26),
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                    ),
                  ),

                  SizedBox(height: getHeight(202)),

                  CustomSubmitButton(
                    text: "واصل التعلم",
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
