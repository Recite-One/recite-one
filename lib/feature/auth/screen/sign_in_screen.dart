import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/global_widget/custom_appbar.dart';
import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
import 'package:najwa_brighach/core/global_widget/custom_textfield.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/feature/auth/controller/sign_in_controller.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../../core/utils/validators/app_validators.dart';
import '../../start_and_end_time/star_end_time.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final controller = Get.put(SignInController());
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: ""),
      body: SafeArea(
        bottom: true,
        child: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: getWidth(24)),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: getHeight(37)),
                  Align(
                    alignment: Alignment.center,
                    child: Column(
                      children: [
                        ClipRRect(
                          child: Image.asset(
                            IconsPath.quran,
                            height: getHeight(128),
                            width: getWidth(128),
                          ),
                        ),

                        SizedBox(height: getHeight(20)),
                        CustomText(
                          text: "!أهلا وسهلا",
                          color: AppColors.primaryTextColor,
                          fontSize: getWidth(30),
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: getHeight(8)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 80),
                          child: CustomText(
                            textAlign: TextAlign.center,
                            text: "سجّل الدخول إلى حسابك",
                            color: AppColors.textGrey2,
                            fontSize: getWidth(20),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: getHeight(24, maxHeight: 26)),

                  CustomTextfield(
                    borderColor: AppColors.textFieldBorder,
                    radius: 24,
                    bgColor: AppColors.textFieldColor,
                    controller: controller.emailController,
                    hintext: "أدخل بريدك الإلكتروني",
                    title: "البريد الإلكتروني",
                  ),

                  SizedBox(height: getHeight(10)),
                  Container(
                    alignment: Alignment.topRight,
                    child: CustomText(
                      text: "كلمة المرور",
                      fontSize: getWidth(18),
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: getHeight(10, maxHeight: 12)),

                  Obx(() {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      // align children right (for RTL error text)
                      children: [
                        TextFormField(
                          controller: controller.passController,
                          obscureText: controller.isPasswordHidden.value,
                          obscuringCharacter: "*",

                          textDirection: TextDirection.ltr,
                          textAlign: TextAlign.end,
                          style: GoogleFonts.inter(
                            fontSize: getWidth(16, maxWidth: 16),
                            fontWeight: FontWeight.w400,
                            color: AppColors.textBlack,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColors.textFieldColor,
                            hintText: 'أدخل كلمة المرور الخاصة بك',
                            hintTextDirection: TextDirection.ltr,

                            hintStyle: GoogleFonts.inter(
                              fontSize: getWidth(16),
                              fontWeight: FontWeight.w400,
                              color: AppColors.hintText,
                            ),
                            prefixIcon: GestureDetector(
                              onTap: controller.togglePasswordVisibility,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 16.0,
                                  right: 8.0,
                                  top: 14,
                                  bottom: 14,
                                ),
                                child: Image.asset(
                                  controller.isPasswordHidden.value
                                      ? IconsPath.eye1
                                      : IconsPath.eyeOn,
                                ),
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),

                              borderSide: BorderSide(
                                color: AppColors.textFieldBorder,
                                width: 1.5,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide(
                                color: AppColors.textFieldBorder,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide(
                                color: AppColors.textFieldBorder,

                                width: 1.5,
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide(
                                color: AppColors.textFieldBorder,
                                width: 1.5,
                              ),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide(
                                color: AppColors.textFieldBorder,
                                width: 1.5,
                              ),
                            ),
                            errorText: null,
                          ),
                        ),
                      ],
                    );
                  }),

                  SizedBox(height: getHeight(16)),

                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () {
                        final controller = Get.put(TimeStatus());

                        Get.toNamed(AppRoutes.forgotPasswordScreen);
                      },

                      child: CustomText(
                        text: "هل نسيت كلمة المرور؟",
                        fontSize: getWidth(16),
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  SizedBox(height: getHeight(16, maxHeight: 18)),

                  CustomSubmitButton(
                    text: "تابع",
                    onTap: () {
                      String? checkPass = AppValidator.validatePasswordLogin(
                        controller.passController.text,
                      );

                      String? checkEmail = AppValidator.validateEmail(
                        controller.emailController.text,
                      );

                      if (checkEmail == null && checkPass == null) {
                        controller.loginIn();
                      }
                    },
                    bgColor: AppColors.primaryColor,
                  ),

                  SizedBox(height: getHeight(24, maxHeight: 26)),

                  Align(
                    alignment: Alignment.center,
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        children: [
                          TextSpan(
                            text: 'هل لديك حساب؟ ',

                            style: TextStyle(
                              fontFamily: "inter",
                              color: AppColors.textGrey2,
                              fontWeight: FontWeight.w600,
                              fontSize: getWidth(16),
                            ),
                          ),
                          TextSpan(
                            text: 'أنشئ حسابًا',
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontSize: getWidth(16),
                              fontWeight: FontWeight.w600,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.toNamed(AppRoutes.signUpScreen);
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
