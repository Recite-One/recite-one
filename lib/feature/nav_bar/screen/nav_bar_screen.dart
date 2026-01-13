import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/config/constants/auth_constants.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/const/token_key.dart';
import '../../../core/services/storage_services/storage_service.dart';
import '../../start_and_end_time/star_end_time.dart';
import '../controller/nav_bar_controller.dart';

class NavBarScreen extends StatelessWidget {
  NavBarScreen({super.key}) {
    Get.put(NavBarController());

  }

  @override
  Widget build(BuildContext context) {
    getToken();

    Get.put(TimeStatus());

    return Scaffold(
      body: GetX<NavBarController>(
        builder: (controller) => controller.screens[controller.currentIndex],
      ),

      /// Bottom navigation using BottomAppBar for full control
      bottomNavigationBar: GetX<NavBarController>(
        builder: (controller) {
          return SafeArea(
            top: false,
            bottom: false, // ignore top safe area
            child: Container(
              padding: EdgeInsets.only(bottom: 25, top: 10, right: 10),
              decoration: BoxDecoration(
                color: AppColors.scaffoldBgColor,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.navbarShadow,
                    spreadRadius: 4,
                    blurRadius: 4,
                    offset: Offset(0, 0),
                  ),
                ],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              // adjust as needed
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(controller.activeIcons.length, (index) {
                  final isActive = controller.currentIndex == index;
                  return GestureDetector(
                    onTap: () => controller.changeIndex(index),
                    behavior: HitTestBehavior.translucent,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        isActive
                            ? controller.activeIcons[index]
                            : controller.inActiveIcons[index],
                        const SizedBox(height: 2),
                        Text(
                          controller.labels.length > index
                              ? controller.labels[index]
                              : '',
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: getWidth(18),
                            color: isActive
                                ? AppColors.primaryColor
                                : AppColors.primaryTextColor,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> getToken() async {
    final SharedPreferences sp = await SharedPreferences.getInstance();
    String? token = sp.getString(TokenKey.accessToken);

    if (token != null) {
      StorageService().saveData(AuthConstants.accessToken, token);
    }
  }
}
