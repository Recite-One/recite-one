import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';

class CustomAppbarOnboarding extends StatelessWidget implements PreferredSizeWidget {
  final String? titleText;
  final VoidCallback? onBack;
  final RxDouble? progress;

  const CustomAppbarOnboarding({
    super.key,
    this.titleText,
    this.onBack,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0, // Remove shadow
      surfaceTintColor: Colors.transparent,

      // Add this to fix status bar icons
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),

      leading: GestureDetector(
        onTap: onBack ?? () => Get.back(),
        child: const Icon(Icons.arrow_back_ios),
      ),
      title: progress != null
          ? Obx(
            () => ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()..rotateY(math.pi), // Flip horizontally
            child: LinearProgressIndicator(
              value: progress!.value,
              minHeight: 12,
              backgroundColor: const Color(0xFFE1E7ED),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.indicator),
            ),
          ),
        ),
      )
          : Text(titleText ?? ""),



    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}