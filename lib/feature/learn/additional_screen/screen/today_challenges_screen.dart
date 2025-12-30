import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/feature/learn/additional_screen/controller/today_challenges_controller.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/global_widget/custom_submit_button.dart';
import '../../../../core/global_widget/custom_text.dart';
import '../../../../core/route/route.dart';
import '../../widget/progress_card.dart';

class TodayChallengesScreen extends StatelessWidget {
  TodayChallengesScreen({super.key});

  final controller = Get.put(TodayChallengesController());

  @override
  Widget build(BuildContext context) {
    controller.getChallenge();
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
          alignment: Alignment.center,
          child: Obx(() {
            return controller.isCheck.value
                ? Center(
                    child: SpinKitCircle(
                      size: 80,
                      color: AppColors.primaryColor,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      SizedBox(height: getHeight(102)),

                      CustomText(
                        ///
                        text: "تَمَيَّزْ اليَوْم",
                        color: AppColors.primaryTextColor,
                        fontWeight: FontWeight.w700,
                        fontSize: getWidth(32),
                      ),
                      SizedBox(height: getHeight(64)),

                      ProgressCard(
                        title: "اكسب 5 نجوم",
                        progress: 100.0,
                        progressText: "1/${1}",
                        iconPath: IconsPath.starBgr, // your custom image path
                      ),
                      SizedBox(height: getHeight(12)),
                      ProgressCard(
                        title:
                            " أكمل ${controller.dailyChallengesResponse.value?.data.totalChallenge} دروس ",
                        progress:
                            (controller
                                    .dailyChallengesResponse
                                    .value
                                    ?.data
                                    .completedChallenge ??
                                0) /
                            controller
                                .dailyChallengesResponse
                                .value!
                                .data
                                .totalChallenge,
                        progressText:
                            "${controller.dailyChallengesResponse.value?.data.totalChallenge}/${controller.dailyChallengesResponse.value?.data.completedChallenge}",
                        iconPath: IconsPath.trophy, // your custom image path
                      ),

                      SizedBox(height: getHeight(12)),
                      ProgressCard(
                        title: "احصل على نتيجة ‎ ‎75%+ في درس واحد",
                        progress:
                            (controller
                                    .dailyChallengesResponse
                                    .value
                                    ?.data
                                    .completedPercentage ??
                                0) /
                            controller
                                .dailyChallengesResponse
                                .value!
                                .data
                                .totalChallenge,
                        progressText:
                            "${controller.dailyChallengesResponse.value?.data.totalChallenge}/${controller.dailyChallengesResponse.value?.data.completedPercentage}",
                        iconPath:
                            IconsPath.networkBgr, // your custom image path
                      ),

                      Spacer(),
                      CustomSubmitButton(
                        text: "تابع",
                        onTap: () {
                          // controller.playConfetti();

                          Get.toNamed(AppRoutes.startedSteakScreen);
                        },
                      ),
                      SizedBox(height: getHeight(24)),
                    ],
                  );
          }),
        ),
      ),
    );
  }
}
