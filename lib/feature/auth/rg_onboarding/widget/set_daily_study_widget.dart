import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../controller/second_onboarding_controller.dart';

class SetDailyStudyScreen extends StatelessWidget {
  SetDailyStudyScreen({super.key});

  final SelectRoleController controller = Get.put(SelectRoleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          // 👈 makes screen scrollable
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [
                        SvgPicture.asset(
                          IconsPath.goal,
                          width: getWidth(64),
                          height: getHeight(64),
                        ),
                        SizedBox(height: getHeight(12)),
                        CustomText(
                          textAlign: TextAlign.center,
                          text: "حدد هدفًا يوميًّا للدراسة",
                          fontSize: getWidth(28),
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryTextColor,
                        ),
                        SizedBox(height: getHeight(8)),
                        CustomText(
                          textAlign: TextAlign.center,
                          text: "اجعل القرآن أَوْلى أَوْلويّاتك!",
                          fontSize: getWidth(20),
                          fontWeight: FontWeight.w500,
                          color: AppColors.primaryTextColor,
                          textDirection: TextDirection.rtl,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: getHeight(24)),

                  // First Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            controller.isSetStudy.value = true;
                            controller.progress.value = 0.67;
                            controller.selectedIndexSetStudy.value = 5;
                          },
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  width: 1,
                                  color:
                                      controller.selectedIndexSetStudy.value ==
                                          5
                                      ? AppColors.purple
                                      : AppColors.bordarE0E0,
                                ),
                              ),
                              child: Image.asset(
                                IconsPath.minutes5,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: getWidth(16)),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            controller.isSetStudy.value = true;
                            controller.progress.value = 0.67;
                            controller.selectedIndexSetStudy.value = 10;
                          },
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  width: 1,
                                  color:
                                      controller.selectedIndexSetStudy.value ==
                                          10
                                      ? AppColors.green
                                      : AppColors.bordarE0E0,
                                ),
                              ),
                              child: Image.asset(
                                IconsPath.minutes10,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: getHeight(20)),

                  // Second Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: GestureDetector(
                          onTap: () {
                            controller.isSetStudy.value = true;
                            controller.progress.value = 0.67;
                            controller.selectedIndexSetStudy.value = 15;
                          },
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                border: Border.all(
                                  width: 1,
                                  color:
                                      controller.selectedIndexSetStudy.value ==
                                          15
                                      ? AppColors.purple
                                      : AppColors.bordarE0E0,
                                ),
                                borderRadius: BorderRadius.circular(1000),
                              ),
                              child: Image.asset(
                                IconsPath.minutes15,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: getWidth(16)),
                      Flexible(
                        child: GestureDetector(
                          onTap: () {
                            controller.isSetStudy.value = true;
                            controller.progress.value = 0.67;
                            controller.selectedIndexSetStudy.value = 20;
                          },
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                border: Border.all(
                                  width: 1,
                                  color:
                                      controller.selectedIndexSetStudy.value ==
                                          20
                                      ? AppColors.primaryColor
                                      : AppColors.bordarE0E0,
                                ),
                                borderRadius: BorderRadius.circular(1000),
                              ),
                              child: Image.asset(
                                IconsPath.minutes20,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: getHeight(30)), // space at bottom
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}

//rwewee4w@gmail.com
