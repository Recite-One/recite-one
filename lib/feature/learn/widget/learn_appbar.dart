import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/feature/learn/controller/learn_controller.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global_widget/custom_text.dart';
import '../additional_screen/screen/started_steak_screen.dart';

class LearnAppbar extends StatelessWidget implements PreferredSizeWidget {
  LearnAppbar({super.key});

  final LearnController controller = Get.find<LearnController>();

  @override
  Widget build(BuildContext context) {
    controller.getPercentage();

    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.scaffoldBgColor,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0.0,
      elevation: 0.0,
      shadowColor: Colors.transparent,

      title: Obx(() {
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () {
                  Get.to(StartedSteakScreen());
                },
                child: Image.asset(
                  IconsPath.fire,
                  height: getHeight(35),
                  width: getWidth(25),
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: getWidth(6, maxWidth: 6)),
              CustomText(
                text: controller.week.value,
                fontSize: getWidth(14),
                fontWeight: FontWeight.w500,
                color: AppColors.primaryTextColor,
              ),

              SizedBox(width: getWidth(16, maxWidth: 16)),

              Image.asset(
                IconsPath.star,
                height: getHeight(20, maxHeight: 22),
                width: getWidth(20, maxWidth: 22),
              ),
              SizedBox(width: getWidth(6, maxWidth: 6)),
              Obx(() {
                return CustomText(
                  text: controller.myPoint.value,
                  fontSize: getWidth(14),
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryTextColor,
                );
              }),

              SizedBox(width: getWidth(16, maxWidth: 16)),
            ],
          ),
        );
      }),
    );
  }

  // 👇 Needed to define height of the AppBar
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
