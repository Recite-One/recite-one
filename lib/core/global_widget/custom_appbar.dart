import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/feature/auth/controller/varify_code_controller.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool? centerTitle;
  final bool? automaticallyImplyLeading;
  final PreferredSizeWidget? bottom;
  final double? leadingWidth;
  final double? size;
  final FontWeight? fontWeight;
  final Widget? leading;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.centerTitle = false,
    this.bottom,
    this.leadingWidth,
    this.leading,
    this.automaticallyImplyLeading,
    this.size,
    this.fontWeight,
  });

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: leadingWidth,
      automaticallyImplyLeading: automaticallyImplyLeading ?? false,
      forceMaterialTransparency: true,
      leading: GestureDetector(
        onTap: () {
          Get.delete<VarifyCodeController>();
          Get.back();
        },
        child: Padding(padding: EdgeInsets.only(left: 10), child: leading),
      ),
      title: CustomText(
        text: title,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppColors.textBlack,
      ),
      centerTitle: centerTitle,
      bottom: bottom,
    );
  }
}
