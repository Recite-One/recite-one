import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';

import '../../../core/const/icons_path.dart';

class CustomSearchField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final Color hintColor;
  final Color borderColor;
  final Color backgroundColor;
  final Color iconColor;
  final String icon;
  final double borderRadius;
  final double height;
  final double fontSize;
  final EdgeInsetsGeometry contentPadding;
  final void Function(String)? onChanged;

  const CustomSearchField({
    super.key,
    required this.controller,
    this.hintText = "ابحث هنا...",
    this.hintColor = Colors.grey,
    this.borderColor = const Color(0xFFE2E8ED),
    this.backgroundColor = Colors.white,
    this.iconColor = Colors.grey,
    this.icon = IconsPath.search,
    this.borderRadius = 24.0,
    this.height = 52.0,
    this.fontSize = 16.0,
    this.contentPadding = const EdgeInsets.symmetric(
      vertical: 0,
      horizontal: 16,
    ),
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: TextField(
        controller: controller,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
        onChanged: onChanged,
        style: TextStyle(fontSize: fontSize, color: Colors.black),
        decoration: InputDecoration(
          hintText: hintText,
          hintTextDirection: TextDirection.rtl,
          hintStyle: TextStyle(fontSize: fontSize, color: hintColor),
          prefixIcon: Container(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Image.asset(icon, height: getWidth(16), width: getWidth(16)),
          ),
          filled: true,
          fillColor: backgroundColor,
          isDense: true,
          contentPadding: contentPadding,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(color: borderColor, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(color: borderColor, width: 1),
          ),
        ),
      ),
    );
  }
}