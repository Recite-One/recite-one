import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/token_key.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/global_widget/custom_appbar.dart';
import '../../../core/global_widget/custom_submit_button.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../../core/helper/shared_preferences_helper.dart';
import '../controller/varify_code_controller.dart'; // Replace with actual path

class VarifyCodeScreen extends StatelessWidget {
  VarifyCodeScreen({super.key});

  final controller = Get.put(VarifyCodeController());
  final prefs = SharedPreferencesHelper();

  @override
  Widget build(BuildContext context) {
    final email = prefs.getString(TokenKey.email);
    return Scaffold(
      backgroundColor: AppColors.scaffoldBgColor,
      appBar: CustomAppBar(title: "", leading: Icon(Icons.arrow_back_ios)),

      body: SafeArea(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: getWidth(24)),
          child: Column(
            children: [
              Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    SizedBox(height: getHeight(12)),
                    CustomText(
                      text: "تأكيد الرمز",
                      color: AppColors.primaryTextColor,
                      fontSize: getWidth(30),
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: getHeight(8)),
                    Align(
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          Directionality(
                            textDirection: TextDirection.rtl,
                            child: CustomText(
                              text: "الرجاء إدخال الرمز الذي تم إرساله إلى ",
                              color: AppColors.textGrey2,
                              fontSize: getWidth(20),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),

                          Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              CustomText(
                                text: email ?? "jaydonfranci@email.com ",
                                color: AppColors.primaryColor,
                                fontSize: getWidth(18),
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: getHeight(48, maxHeight: 50)),
                  ],
                ),
              ),

              // PIN FIELD
              Center(
                child: SizedBox(
                  width: getWidth(240), // 4 boxes × 50 + spacing
                  child: PinCodeTextField(
                    appContext: context,
                    length: 4,
                    obscureText: false,
                    animationType: AnimationType.fade,
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(8),
                      fieldHeight: getWidth(50),
                      fieldWidth: getWidth(50),
                      fieldOuterPadding: EdgeInsets.symmetric(horizontal: 4),
                      // optional spacing
                      activeFillColor: Colors.white,
                      inactiveFillColor: Colors.white,
                      inactiveColor: Color(0xFFd4dbe6),
                      selectedColor: Color(0xFFd4dbe6),
                      activeColor: AppColors.primaryColor,
                    ),
                    animationDuration: Duration(milliseconds: 300),
                    backgroundColor: Colors.transparent,
                    enableActiveFill: false,
                    controller: controller.otpController,
                    onCompleted: controller.onOtpCompleted,
                    onChanged: controller.updateOtp,
                    beforeTextPaste: controller.canPasteText,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                ),
              ),

              SizedBox(height: getHeight(12)),

              // Countdown OR Resend
              Obx(
                () => Container(
                  alignment: Alignment.center,
                  child: controller.secondsRemaining.value > 0
                      ? Text.rich(
                          TextSpan(
                            text: "${controller.secondsRemaining.value} s ",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: Color(0xFF171717),
                            ),
                            children: [
                              TextSpan(
                                text: "... إعادة إرسال الرمز خلال",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFFAEAEB2),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        )
                      : TextButton(
                          onPressed: controller.resendCode,
                          child: Text(
                            "إعادة إرسال الرمز",
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFFAEAEB2),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                ),
              ),

              SizedBox(height: getHeight(60)),

              CustomSubmitButton(
                text: "إرسال",
                onTap: () {
                  final otp = controller.otpController.text.trim();
                  if (otp.length != 4) {
                    Get.snackbar(
                      "",
                      "رمز التحقق غير صحيح، المرجو ادخال الرقم الذي يتكون من أربعة أرقام .",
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
                          "رمز التحقق غير صحيح، المرجو ادخال الرقم الذي يتكون من أربعة أرقام .",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: getWidth(20),
                          ),
                        ),
                      ),
                    );

                    return;
                  }

                  controller.otpCheck();
                  // Get.toNamed(AppRoutes.resetPasswordScreen);
                },
                bgColor: AppColors.primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
