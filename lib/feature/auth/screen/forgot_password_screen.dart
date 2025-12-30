import 'package:flutter/material.dart';
import 'package:get/get.dart'
    '';
import 'package:najwa_brighach/feature/auth/controller/forgot_password_controller.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/global_widget/custom_appbar.dart';
import '../../../core/global_widget/custom_submit_button.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../../core/global_widget/custom_textfield.dart';
import '../../../core/utils/validators/app_validators.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final controller = Get.put(ForgotPasswordController());
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "", leading: Icon(Icons.arrow_back_ios)),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: getWidth(24)),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(12)),
              Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    CustomText(
                      text: "نسيت كلمة المرور",
                      color: AppColors.primaryTextColor,
                      fontSize: getWidth(30),
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: getHeight(8)),
                    CustomText(
                      textAlign: TextAlign.center,
                      text: "أدخل بريدك الإلكتروني وسنرسل رمز التحقق إلى بريدك",
                      color: AppColors.textGrey2,
                      fontSize: getWidth(20),
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: getHeight(36, maxHeight: 40)),

                    CustomTextfield(
                      borderColor: AppColors.textFieldBorder,
                      radius: 24,
                      bgColor: AppColors.textFieldColor,

                      controller: controller.emailController,
                      hintext: "أدخل بريدك الإلكتروني",
                      title: "البريد الإلكتروني",
                    ),

                    SizedBox(height: getHeight(48, maxHeight: 50)),

                    CustomSubmitButton(
                      text: "أرسل رابط إعادة التعيين",
                      onTap: () {
                        String? checkEmail = AppValidator.validateEmail(
                          controller.emailController.text,
                        );

                        if (checkEmail == null) {
                          controller.sendOtp();
                          // Get.toNamed(AppRoutes.varifyCodeScreen);
                        }
                      },
                      bgColor: AppColors.primaryColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
