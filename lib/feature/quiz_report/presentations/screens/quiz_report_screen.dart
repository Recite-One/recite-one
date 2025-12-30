import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/global_widget/custom_appbar.dart';
import 'package:najwa_brighach/feature/quiz_report/presentations/controllers/quiz_report_controller.dart';

import '../../../../core/const/app_sizes.dart';
import '../../../../core/global_widget/custom_submit_button.dart';
import '../controllers/image_upload_controller.dart';

class QuestionReportScreen extends StatelessWidget {
  final quizReportController = Get.put(QuizReportControllerE());

  final ImageUploadController imageUploadController = Get.put(
    ImageUploadController(),
  );

  QuestionReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "اتصل بنا",
        fontWeight: FontWeight.w700,
        size: 26,
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios, size: getHeight(28)),
      ),
      body: SingleChildScrollView(
        child: Directionality(
          textDirection: TextDirection.rtl, // RTL wrapper
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () async {
                    await imageUploadController.pickImage(ImageSource.gallery);
                  },
                  child: Container(
                    height: 200,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(width: 2, color: AppColors.lightGray),
                    ),
                    alignment: Alignment.center,
                    child: Obx(
                      () => imageUploadController.selectedImage.value != null
                          ? Container(
                              height: double.maxFinite,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                image: DecorationImage(
                                  image: FileImage(
                                    File(
                                      imageUploadController
                                          .selectedImage
                                          .value!
                                          .path,
                                    ),
                                  ),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.camera,
                                  size: 50,
                                  color: Colors.grey.withValues(alpha: 0.5),
                                ),
                                Text(
                                  "إرفاق ملف",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey.withValues(alpha: 0.5),
                                    fontSize: 24,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
        
                Gap(24),
        
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "البريد الإلكتروني",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 24,
                        color: Color(0xFF1F2C37),
                      ),
                    ),
        
                    //
                    Gap(8),
                    TextFormField(
                      controller: quizReportController.emailTEController,
                      keyboardType: TextInputType.emailAddress,
                      style: GoogleFonts.inter(
                        fontSize: getWidth(24),
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFEBEBEB).withValues(alpha: 0.5),
                        hintText: 'أدخل بريدك الإلكتروني',
                        hintStyle: GoogleFonts.inter(
                          fontSize: getWidth(20),
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide(
                            color: AppColors.dividerColor,
                            width: 1.5,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide(
                            color: AppColors.dividerColor,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide(
                            color: AppColors.dividerColor,
                            width: 1.5,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide(
                            color: AppColors.dividerColor,
                            width: 1.5,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide(
                            color: AppColors.dividerColor,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
        
                    Gap(16),
        
                    Text(
                      "الوصف",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 24,
                        color: Color(0xFF1F2C37),
                      ),
                    ),
                    Gap(8),
                    TextFormField(
                      controller: quizReportController.detailsTEController,
                      maxLines: 4,
                      style: GoogleFonts.inter(
                        fontSize: getWidth(26),
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFEBEBEB).withValues(alpha: 0.5),
                        hintText: 'الوصف',
                        hintStyle: GoogleFonts.inter(
                          fontSize: getWidth(20),
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.dividerColor,
                            width: 1.5,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.dividerColor,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.dividerColor,
                            width: 1.5,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.dividerColor,
                            width: 1.5,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.dividerColor,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
        
                    Gap(24),
        
                    CustomSubmitButton(
                      text: "إرسال",
                      onTap: () async {
                        await quizReportController.createQuizReport();
                      },
                      radius: 33,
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
