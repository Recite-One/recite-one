import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/feature/auth/controller/reset_password_controller.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global_widget/custom_appbar.dart';
import '../../../core/global_widget/custom_submit_button.dart';
import '../../../core/global_widget/custom_text.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});

  final controller = Get.put(ResetPasswordController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "", leading: Icon(Icons.arrow_back_ios)),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: getWidth(24)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(12)),
            Align(
              alignment: Alignment.center,
              child: Column(
                children: [
                  CustomText(
                    text: "إعادة تعيين كلمة المرور",
                    color: AppColors.primaryTextColor,
                    fontSize: getWidth(30),
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: getHeight(8)),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 35),
                    child: CustomText(
                      textAlign: TextAlign.center,
                      text: "أدخل كلمة المرور الجديدة هنا",
                      color: AppColors.textGrey2,
                      fontSize: getWidth(20),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: getHeight(80, maxHeight: 100)),

                  Container(
                    alignment: Alignment.topRight,
                    child: CustomText(
                      text: "كلمة المرور الجديدة",
                      fontSize: getWidth(18),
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
                          controller: controller.newPassController,
                          obscureText: controller.isNewPasswordHidden.value,
                          obscuringCharacter: "*",
                          textDirection: TextDirection.ltr,
                          textAlign: TextAlign.end,

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'كلمة المرور مطلوبة';
                            }
                            return null;
                          },
                          style: GoogleFonts.inter(
                            fontSize: getWidth(16, maxWidth: 18),
                            fontWeight: FontWeight.w400,
                            color: AppColors.textBlack,
                          ),
                          decoration: InputDecoration(

                            filled: true,
                            fillColor: const Color(0xFFf6f6f6),
                            hintText: 'أدخل كلمة المرور الجديدة هنا',
                            hintTextDirection: TextDirection.ltr,
                            hintStyle: GoogleFonts.inter(
                              fontSize: getWidth(16, maxWidth: 18),
                              fontWeight: FontWeight.w400,
                              color: AppColors.hintText,
                            ),
                            prefixIcon: GestureDetector(
                              onTap: controller.toggleNewPasswordVisibility,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 16.0,
                                  right: 8.0,
                                  top: 12,
                                  bottom: 12,
                                ),
                                child: Image.asset(
                                  controller.isNewPasswordHidden.value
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
                            null, /// don’t show errorText inside field to avoid duplicate
                          ),
                        ),

                        // Show error message below field aligned right
                      ],
                    );
                  }),

                  SizedBox(height: getHeight(20, maxHeight: 24)),

                  Container(
                    alignment: Alignment.topRight,
                    child: CustomText(
                      text: "تأكيد كلمة المرور الجديدة",
                      fontSize: getWidth(18),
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
                          controller: controller.confirmPassController,
                          obscureText: controller.isConPasswordHidden.value,
                          obscuringCharacter: "*",
                          textDirection: TextDirection.ltr,
                          textAlign: TextAlign.end,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'كلمة المرور مطلوبة';
                            }
                            return null;
                          },
                          style: GoogleFonts.cairo(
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
                              fontSize: getWidth(16, maxWidth: 18),
                              fontWeight: FontWeight.w400,
                              color: AppColors.hintText,
                            ),
                            prefixIcon: GestureDetector(
                              onTap: controller.toggleConPasswordVisibility,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 16.0,
                                  right: 8.0,
                                  top: 12,
                                  bottom: 12,
                                ),
                                child: Image.asset(
                                  controller.isConPasswordHidden.value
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
                            errorText: null,
                          ),
                        ),
                      ],
                    );
                  }),

                  SizedBox(height: getHeight(48, maxHeight: 50)),

                  CustomSubmitButton(
                    text: "احفظ وسجّل الدخول",
                    onTap: () {
                      if (controller.confirmPassController.text.length >= 6) {
                        if (controller.newPassController.text ==
                            controller.confirmPassController.text) {
                          controller.resetPassword();
                        } else {
                          Get.snackbar(
                            "",
                            "كلمة المرور غير متطابقة.",
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.redAccent,
                            colorText: Colors.white,

                            titleText: Directionality(
                              textDirection: TextDirection.rtl,
                              child: Text(
                                "",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            messageText: Directionality(
                              textDirection: TextDirection.rtl,
                              child: Text(
                                "كلمة المرور غير متطابقة.",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: getWidth(20)

                                ),
                              ),
                            ),
                          );
                        }
                      } else {
                        EasyLoading.showSuccess(
                          "يجب أن تتكون كلمة المرور من 6 أحرف على الأقل.",
                          duration: const Duration(seconds: 2),
                        );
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
    );
  }
}

class CustomAlertDialog {
  static void showTermsDialog({
    required VoidCallback onAgree,
    VoidCallback? onDisagree,
  }) {
    Get.dialog(
      Directionality(
        textDirection: TextDirection.rtl, // Arabic/RTL support
        child: AlertDialog(
          backgroundColor: AppColors.white, // Set background to white
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    fontSize: getWidth(16),
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                  children: [
                    TextSpan(text: "أوافق على شروط الخدمة وسياسة الخصوصية، وأوافق على تلقي الرسائل الإلكترونية، وأؤكد بأن المعلومات التي قدمتها صحيحة ودقيقة."),
                    // TextSpan(
                    //   text: "شروط الخدمة",
                    //   style: TextStyle(
                    //     fontWeight: FontWeight.bold,
                    //     color: Colors.blue,
                    //   ),
                    // ),
                    // TextSpan(text: " و "),
                    // TextSpan(
                    //   text: "شروط الاستخدام",
                    //   style: TextStyle(
                    //     fontWeight: FontWeight.bold,
                    //     color: Colors.blue,
                    //   ),
                    // ),
                    // TextSpan(
                    //   text:
                    //       " بما في ذلك الموافقة على الاتصالات الإلكترونية وأؤكد أن المعلومات المقدمة هي خاصة بي.",
                    // ),
                  ],
                ),
              ),

              SizedBox(height: getHeight(40)),
              Column(
                children: [
                  CustomSubmitButton(
                    text: "أوافق، تابع",
                    onTap: () {
                      if (Get.isDialogOpen == true) Get.back();

                      CustomAlertDialogSuccess.showTermsDialog(
                        onAgree: () {
                        },
                        onDisagree: () {
                        },
                      );
                    },
                    radius: 24,
                  ),
                  SizedBox(height: getHeight(12)),
                  CustomSubmitButton(
                    bgColor: AppColors.white,
                    textColor: AppColors.primaryTextColor,
                    border: Color(0xFFD2DAE3),
                    text: "لا أوافق",
                    onTap: () {
                      if (Get.isDialogOpen == true) Get.back();

                      CustomAlertDialogSuccess.showTermsDialog(
                        onAgree: () {},
                        onDisagree: () {},
                      );
                    },
                    radius: 40,
                  ),

                  SizedBox(height: getHeight(12)),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }
}

class CustomAlertDialogSuccess {
  static void showTermsDialog({
    required VoidCallback onAgree,
    VoidCallback? onDisagree,
  }) {
    Get.dialog(
      Directionality(
        textDirection: TextDirection.rtl, // Arabic/RTL support
        child: AlertDialog(
          backgroundColor: AppColors.white, // Set background to white
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                IconsPath.successP,
                height: getHeight(134),
                width: getWidth(134),
              ),
              SizedBox(height: getHeight(24)),

              CustomText(
                text: "تم بنجاح",
                fontWeight: FontWeight.w600,
                fontSize: getWidth(18),
                color: AppColors.primaryTextColor,
              ),
              SizedBox(height: getHeight(5)),

              CustomText(
                text: "تم إنشاء كلمة المرور بنجاح",
                fontWeight: FontWeight.w600,
                fontSize: getWidth(14),
                color: Color(0xFFAEAEB2),
              ),
              SizedBox(height: getHeight(20)),

              CustomSubmitButton(
                text: "تابع",
                onTap: () {
                  Get.toNamed(AppRoutes.signInScreen);
                },
                radius: 40,
              ),

              SizedBox(height: getHeight(12)),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }
}
