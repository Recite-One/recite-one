import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/global_widget/custom_textfield.dart';
import 'package:najwa_brighach/feature/learn/controller/get_certificate_controller.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/const/token_key.dart';
import '../../../core/global_widget/custom_appbar.dart';
import '../../../core/global_widget/custom_submit_button.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../../core/helper/shared_preferences_helper.dart';
import '../../../core/utils/validators/app_validators.dart';
import '../../start_and_end_time/star_end_time.dart';

class GetCertificateScreen extends StatelessWidget {
  final String percentage;
  GetCertificateScreen({super.key, required this.percentage});

  final controller = Get.put(GetCertificateController());
  // final timeStatusController = Get.put(TimeStatus());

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
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                      children: [
                        TextSpan(
                          text: "${percentage} من 100 ",
                          style: TextStyle(
                            color: AppColors.primaryTextColor,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(
                          text: "وأتممت المستوى المبتدئ من رواية ورش عن نافع.",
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
                      text: "زادك الله توفيقًا $name! ",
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
                          "الرجاء ادخال اسمك الكامل الذي تود أن يكتب في الشهادة.",
                      color: AppColors.primaryTextColor,
                      fontWeight: FontWeight.w600,
                      fontSize: getWidth(22),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  SizedBox(height: getHeight(10)),

                  CustomTextfield(
                    isTitle: false,
                    controller: controller.nameController,
                    hintext: "أدخل اسمك الكامل",
                    title: "",
                  ),
                  SizedBox(height: getHeight(40)),

                  Container(
                    alignment: Alignment.topRight,
                    margin: EdgeInsets.only(left: 30),

                    child: CustomText(
                      text:
                          "الرجاء ادخال بريدك الالكتروني الذي تود إرسال الشهادة إليه.",
                      color: AppColors.primaryTextColor,
                      fontWeight: FontWeight.w600,
                      fontSize: getWidth(22),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  SizedBox(height: getHeight(10)),

                  CustomTextfield(
                    isTitle: false,
                    controller: controller.emailController,
                    hintext: "أدخل بريدك الإلكتروني",
                    title: "",
                  ),

                  SizedBox(height: getHeight(40)),

                  CustomSubmitButton(
                    text: "احصل على الشهادة",
                    onTap: () {
                      String? checkEmail = AppValidator.validateEmail(
                        controller.emailController.text,
                      );
                      if (checkEmail == null &&
                          controller.nameController.text.isNotEmpty) {
                        controller.sendCertificate();
                      }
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
