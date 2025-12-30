import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/global_widget/custom_appbar.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/feature/profile/controller/profile_controller.dart';

import '../../../core/const/app_colors.dart';
import '../../learn/additional_screen/controller/start_steak_controller.dart';
import '../setting/screen/favorite_questions_screen.dart';
import '../widget/learning_progress_widget.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final controller = Get.put(ProfileController());
  final StartSteakController startSteakController =
      Get.find<StartSteakController>();

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBgColor.withAlpha(250),
      appBar: CustomAppBar(title: "ملفي الشخصي", centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.scaffoldBgColor,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x296949FF),
                      spreadRadius: 0,
                      blurRadius: 12,
                      offset: Offset(0, 0),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.toNamed(AppRoutes.settingsScreen);
                          },
                          child: Image.asset(
                            IconsPath.settings,
                            height: getHeight(24),
                            width: getWidth(24),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Image.asset(
                            IconsPath.quran,
                            height: getHeight(72),
                            width: getWidth(72),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: getHeight(20)),
                    CustomText(
                      text: controller.userModel.value?.data?.firstName ?? "",
                      fontWeight: FontWeight.w600,
                      fontSize: getWidth(20),
                      color: AppColors.primaryTextColor,
                    ),
                    SizedBox(height: getHeight(8)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            CustomText(
                              text: "!",
                              fontWeight: FontWeight.w400,
                              fontSize: getWidth(16),
                              color: AppColors.primaryTextColor,
                            ),
                            CustomText(
                              text:
                                  "مواظَبة لمدة ${startSteakController.streakActive.value} أيام",
                              fontWeight: FontWeight.w400,
                              fontSize: getWidth(20),
                              color: AppColors.primaryTextColor,
                            ),
                          ],
                        ),
                        SizedBox(width: getWidth(6)),
                        Image.asset(
                          IconsPath.fire,
                          height: getWidth(20),
                          width: getWidth(28),
                        ),
                      ],
                    ),
                    SizedBox(height: getHeight(8)),
                    Container(
                      margin: EdgeInsets.only(right: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          CustomText(
                            text: "  أتعلم رواية ورش عن نافع ",
                            fontWeight: FontWeight.w400,
                            fontSize: getWidth(20),
                            color: AppColors.primaryTextColor,
                            textDirection: TextDirection.rtl,
                          ),
                          Image.asset(
                            IconsPath.quranActive,
                            height: getWidth(16),
                            width: getWidth(20),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Obx(() {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: _buildButton(
                        title: "الأسئلة المفضّلة",
                        index: 0,
                        padding: 0,
                      ),
                    ),
                    SizedBox(width: 20),

                    Expanded(
                      child: _buildButton(
                        title: "مدى التقدّم",
                        index: 2,
                        padding: 0,
                      ),
                    ),
                  ],
                );
              }),
              SizedBox(height: 24),
              Obx(
                () => Expanded(
                  child: controller.selectedIndex.value == 0
                      ? FavoriteQuestionsScreen()
                      : LearningProgressWidget(),

                  //
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildButton({
    required String title,
    required int index,
    required double padding,
  }) {
    final isSelected = controller.selectedIndex.value == index;

    return GestureDetector(
      onTap: () => controller.select(index),
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: getWidth(4), vertical: getHeight(8)),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: AppColors.borderBE6, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.white,
              blurRadius: 6, // Softness
              offset: Offset(0, 3), // Position
            ),
          ],
        ),
        child: CustomText(
          text: title,

          fontSize: getWidth(16),
          fontWeight: isSelected ? FontWeight.w900 : FontWeight.w500,
          color: isSelected ? Colors.white : AppColors.primaryTextColor,
          textDirection: TextDirection.rtl,
        ),
      ),
    );
  }
}
