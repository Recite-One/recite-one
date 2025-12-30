import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:najwa_brighach/core/global_widget/custom_textfield.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/core/utils/validators/app_validators.dart';
import 'package:najwa_brighach/feature/auth/controller/sign_up_controller.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global_widget/custom_appbar.dart';
import '../../../core/global_widget/custom_submit_button.dart';
import '../../../core/global_widget/custom_text.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: ""),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: getWidth(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Column(
                children: [
                  CustomText(
                    text: "إنشاء حساب",
                    color: AppColors.primaryTextColor,
                    fontSize: getWidth(30),
                    fontWeight: FontWeight.w600,
                  ),


                ],
              ),
            ),

            SizedBox(height: getHeight(36, maxHeight: 40)),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextfield(
                            borderColor: AppColors.textFieldBorder,
                            radius: 24,
                            bgColor: AppColors.textFieldColor,
                            controller: controller.lastController,
                            hintext: "أدخل اسمك العائلي",
                            title: "الاسم العائلي",
                          ),
                        ),


                        SizedBox(width: getWidth(16, maxWidth: 20)),



                        Expanded(
                          child: CustomTextfield(
                            borderColor: AppColors.textFieldBorder,
                            radius: 24,
                            bgColor: AppColors.textFieldColor,
                            controller: controller.firstController,
                            hintext: "أدخل اسمك الشخصي",
                            title: "الاسم الشخصي",
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: getHeight(16, maxHeight: 20)),
                    CustomTextfield(
                      borderColor: AppColors.textFieldBorder,
                      radius: 24,
                      bgColor: AppColors.textFieldColor,
                      controller: controller.userNameController,
                      hintext: "أدخل اسم المستخدم الخاص بك",
                      title: "اسم المستخدم",
                    ),
                    SizedBox(height: getHeight(16, maxHeight: 20)),
                    CustomTextfield(
                      borderColor: AppColors.textFieldBorder,
                      radius: 24,
                      bgColor: AppColors.textFieldColor,
                      controller: controller.emailController,
                      hintext: "أدخل بريدك الإلكتروني",
                      title : "البريد الإلكتروني"
                    ),

                    SizedBox(height: getHeight(16, maxHeight: 20)),

                    Container(
                      alignment: Alignment.topRight,

                      child: CustomText(
                        text: " كلمة المرور",
                        fontSize: getWidth(16),
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: getHeight(8, maxHeight: 10)),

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
                              fontSize: getWidth(16, maxWidth: 18),
                              fontWeight: FontWeight.w400,
                              color: AppColors.textBlack,
                            ),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFFf6f6f6),
                              hintText: 'أدخل كلمة المرور',

                              hintTextDirection: TextDirection.ltr,
                              hintStyle: GoogleFonts.inter(
                                fontSize: getWidth(14),
                                fontWeight: FontWeight.w400,
                                color: AppColors.hintText,
                              ),
                              prefixIcon: GestureDetector(
                                onTap: controller.togglePasswordVisibility,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    left: 16.0,
                                    right: 8.0,
                                    top: 12,
                                    bottom: 12,
                                  ),
                                  child: Image.asset(
                                    controller.isPasswordHidden.value
                                        ? IconsPath.eye1
                                        : IconsPath.eyeOn,
                                  ),
                                ),
                              ),
                              // Use same border color on all states to avoid color change on focus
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
                              errorText:
                                  null, // don’t show errorText inside field to avoid duplicate
                            ),
                          ),

                          // Show error message below field aligned right
                        ],
                      );
                    }),

                    SizedBox(height: getHeight(32, maxHeight: 35)),

                    CustomSubmitButton(
                      text: "إنشاء حساب",
                      onTap: () {
                        checkFiled();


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
                              text: 'لديك حساب؟',

                              style: TextStyle(
                                fontFamily: "inter",
                                color: AppColors.textGrey2,
                                fontWeight: FontWeight.w600,
                                fontSize: getWidth(16),
                              ),
                            ),
                            TextSpan(
                              text: ' سجّل الدخول',
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontSize: getWidth(16),
                                fontWeight: FontWeight.w700,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Get.toNamed(AppRoutes.signInScreen);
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
          ],
        ),
      ),
    );
  }


  checkFiled() {
    EasyLoading.instance
      ..loadingStyle = EasyLoadingStyle.custom
      ..indicatorColor = Colors.white
      ..maskType = EasyLoadingMaskType.none
      ..toastPosition = EasyLoadingToastPosition.bottom
      ..textColor = Colors.white
      ..fontSize = 18.0 // ✅ increase font size
      ..backgroundColor = AppColors.red; // Red background for errors

    if (controller.firstController.text.isEmpty) {
      return EasyLoading.showError(
        '.الاسم الشخصي مطلوب',
        duration: const Duration(seconds: 2),

      );
    }

    if (controller.lastController.text.isEmpty) {
      return EasyLoading.showError(
        '.الاسم العائلي مطلوب',
        duration: const Duration(seconds: 2),
      );
    }

    if (controller.userNameController.text.isEmpty) {
      return EasyLoading.showError(
        '.اسم المستخدم مطلوب',
        duration: const Duration(seconds: 2),
      );
    }

    if (AppValidator.validateEmail(controller.emailController.text) == null &&
        AppValidator.validatePasswordLogin(controller.passController.text) == null) {
      controller.registration();
    }
  }




}
