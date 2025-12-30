import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/feature/profile/controller/profile_controller.dart';
import 'package:najwa_brighach/feature/profile/setting/controller/edit_profile_controller.dart';

import '../../../../core/global_widget/custom_appbar.dart';
import '../../../../core/global_widget/custom_textfield.dart';
import '../../../../core/route/route.dart';
import '../../widget/custom_row.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});

  final controller = Get.put(EditProfileController());
  final profileController = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "الحساب",
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios, size: getHeight(28)),
      ),

      body: Container(
        margin: EdgeInsets.only(
          left: getWidth(20),
          right: getWidth(20),
          top: getHeight(34),
          bottom: getHeight(20),
        ),
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.asset(
                      IconsPath.profileIcon1,
                      height: getWidth(68),
                      width: getWidth(68),
                      fit: BoxFit.cover,
                    ),
                  ),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CustomText(
                        text:
                            profileController
                                .userModel
                                .value
                                ?.data
                                ?.firstName ??
                            "يترك",
                        fontSize: getWidth(22),
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryTextColor,
                      ),
                      SizedBox(height: getHeight(4)),

                      CustomText(
                        text:
                            profileController.userModel.value?.data?.email ??
                            "naj@gmail.com",
                        fontSize: getWidth(16),
                        fontWeight: FontWeight.w500,
                        color: AppColors.textColor2D2D,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: getHeight(20)),

              CustomTextfield(
                readOnly: true,
                borderColor: AppColors.textFieldBorder,
                radius: 24,
                bgColor: AppColors.textFieldColor,
                controller: controller.userNameController,
                hintext:
                    profileController.userModel.value?.data?.userName ?? "",

                title: "اسم المستخدم",
              ),

              SizedBox(height: getHeight(20)),

              CustomTextfield(
                readOnly: true,
                borderColor: AppColors.textFieldBorder,
                radius: 24,
                bgColor: AppColors.textFieldColor,
                controller: controller.emailController,
                hintext: profileController.userModel.value?.data?.email ?? "",

                title: "البريد الإلكتروني",
              ),

              SizedBox(height: getHeight(24)),

              GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoutes.changePassword);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.textFieldColor,
                    borderRadius: BorderRadius.circular(24),

                    border: Border.all(color: AppColors.textFieldBorder),
                  ),
                  child: CustomRow(
                    title: 'تغيير كلمة المرور',
                    textSize: 18,
                    padding: 12,
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
