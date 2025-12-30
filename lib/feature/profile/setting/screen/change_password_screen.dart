import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:najwa_brighach/feature/profile/setting/controller/change_password_controller.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/const/icons_path.dart';
import '../../../../core/global_widget/custom_appbar.dart';
import '../../../../core/global_widget/custom_submit_button.dart';
import '../../../../core/global_widget/custom_text.dart';
import 'package:get/get.dart';

class ChangePassword extends StatelessWidget {
  ChangePassword({super.key});

  final controller = Get.put(ChangePasswordController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          title: "الحساب",
          leading: Icon(Icons.arrow_back_ios, size: getHeight(28)),
          centerTitle: true,
        ),
        body: Container(
          margin: EdgeInsets.symmetric(horizontal: getWidth(24)),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: getHeight(40)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CustomText(
                      text: "تغيير كلمة المرور",
                      color: AppColors.primaryTextColor,
                      fontSize: getWidth(18),
                      fontWeight: FontWeight.w700,
                    ),
                    SizedBox(height: getHeight(20)),
            
                    Container(
                      alignment: Alignment.topRight,
                      child: CustomText(
                        text: "كلمة المرور القديمة",
                        fontSize: getWidth(14, maxWidth: 16),
                        fontWeight: FontWeight.w600,
                        color: AppColors.black922,
                      ),
                    ),
            
                    SizedBox(height: getHeight(8, maxHeight: 10)),
            
                    Obx(
                      () => Directionality(
                        textDirection: TextDirection.rtl,
                        child: Container(
                          height: 52,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Color(0xFFf6f6f6),
                            border: Border.all(color: Color(0xFFebebeb), width: 1),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Center(
                            child: TextField(
                              controller: controller.oldPassController,
                              obscureText: controller.isOldPasswordHidden.value,
            
                              style: GoogleFonts.figtree(
                                fontSize: getWidth(16, maxWidth: 18),
                                fontWeight: FontWeight.w400,
                                color: AppColors.textBlack,
                              ),
                              textAlign: TextAlign.right,
                              decoration: InputDecoration(
                                hintText: 'كلمة المرور القديمة',
                                hintStyle: GoogleFonts.figtree(
                                  fontSize: getWidth(16, maxWidth: 18),
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.hintText,
                                ),
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.only(
                                    left: 20,
                                    top: 6,
                                    bottom: 12,
                                  ),
                                  child: GestureDetector(
                                    onTap: controller.toggleOldPasswordVisibility,
                                    child: controller.isOldPasswordHidden.value
                                        ? Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Image.asset(IconsPath.eyeOutline),
                                          )
                                        : Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Image.asset(
                                              IconsPath.eyeOn,
                                            ),
                                          ),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
            
                    SizedBox(height: getHeight(20, maxHeight: 24)),
            
                    Container(
                      alignment: Alignment.topRight,
                      child: CustomText(
                        text: "كلمة المرور الجديدة",
                        fontSize: getWidth(14, maxWidth: 16),
                        fontWeight: FontWeight.w600,
                        color: AppColors.black922,
                      ),
                    ),
            
                    SizedBox(height: getHeight(8, maxHeight: 10)),
            
                    Obx(
                      () => Directionality(
                        textDirection: TextDirection.rtl,
                        child: Container(
                          height: 52,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Color(0xFFf6f6f6),
                            border: Border.all(
                              color: AppColors.textFieldBorder,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Center(
                            child: TextField(
                              controller: controller.newPassController,
                              obscureText: controller.isNewPasswordHidden.value,
                              style: GoogleFonts.figtree(
                                fontSize: getWidth(16, maxWidth: 18),
                                fontWeight: FontWeight.w400,
                                color: AppColors.textBlack,
                              ),
                              textAlign: TextAlign.right,
                              decoration: InputDecoration(
                                hintText: 'كلمة المرور الجديدة',
                                hintStyle: GoogleFonts.figtree(
                                  fontSize: getWidth(16, maxWidth: 18),
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.hintText,
                                ),
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.only(
                                    left: 20,
                                    top: 6,
                                    bottom: 12,
                                  ),
                                  child: GestureDetector(
                                    onTap: controller.toggleNewPasswordVisibility,
                                    child: controller.isNewPasswordHidden.value
                                        ? Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Image.asset(IconsPath.eyeOutline),
                                          )
                                        : Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Image.asset(
                                              IconsPath.eyeOn,
                                            ),
                                          ),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
            
                    SizedBox(height: getHeight(20, maxHeight: 24)),
            
                    Container(
                      alignment: Alignment.topRight,
                      child: CustomText(
                        text: "تأكيد كلمة المرور الجديدة",
                        fontSize: getWidth(14, maxWidth: 16),
                        fontWeight: FontWeight.w600,
                        color: AppColors.black922,
                      ),
                    ),
            
                    SizedBox(height: getHeight(8, maxHeight: 10)),
            
                    Obx(
                      () => Directionality(
                        textDirection: TextDirection.rtl,
                        child: Container(
                          height: 52,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Color(0xFFf6f6f6),
                            border: Border.all(
                              color: AppColors.textFieldBorder,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Center(
                            child: TextField(
                              controller: controller.confirmPassController,
                              obscureText: controller.isConPasswordHidden.value,
                              style: GoogleFonts.figtree(
                                fontSize: getWidth(16, maxWidth: 18),
                                fontWeight: FontWeight.w400,
                                color: AppColors.textBlack,
                              ),
                              textAlign: TextAlign.right,
                              decoration: InputDecoration(
                                hintText: 'تأكيد كلمة المرور الجديدة',
                                hintStyle: GoogleFonts.figtree(
                                  fontSize: getWidth(16, maxWidth: 18),
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.hintText,
                                ),
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.only(
                                    left: 20,
                                    top: 6,
                                    bottom: 12,
                                  ),
                                  child: GestureDetector(
                                    onTap: controller.toggleConPasswordVisibility,
                                    child: controller.isConPasswordHidden.value
                                        ? Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Image.asset(IconsPath.eyeOutline),
                                          )
                                        : Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Image.asset(
                                              IconsPath.eyeOn,
                                            ),
                                          ),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
            
                    SizedBox(height: getHeight(63, maxHeight: 70)),
            
                    CustomSubmitButton(
                      text: "تحديث كلمة المرور",
                      onTap: () {
                        if (controller.confirmPassController.text.length >= 6 &&
                            controller.newPassController.text.length >= 6) {
                          if (controller.newPassController.text ==
                                  controller.confirmPassController.text &&
                              controller.oldPassController.text.isNotEmpty) {
                            controller.changePassword();
                          } else {
                            EasyLoading.showSuccess(
                              " .كلمة المرور غير متطابقة",
                              duration: const Duration(seconds: 2),
                            );
                          }
                        } else {
                          EasyLoading.showSuccess(
                            ".كلمة المرور يجب أن لا تقل عن 6 أحرف ",
                            duration: const Duration(seconds: 2),
                          );
                        }
                      },
                      bgColor: AppColors.primaryColor,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
