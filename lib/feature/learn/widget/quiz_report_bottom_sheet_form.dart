import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:najwa_brighach/feature/learn/controller/quiz_report_controller.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/const/icons_path.dart';
import '../../../core/global_widget/custom_submit_button.dart';

Future<dynamic> quizReportBottomSheetForm({
  required QuizReportController quizReportController,
  required BuildContext context,
  required String questionId,
}) {
  return showModalBottomSheet(
    isDismissible: false,
    context: context,
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        padding: EdgeInsets.all(16),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Report a mistake",
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Color(0xFF1F2C37),
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      quizReportController.clearData();
                      Get.back();
                    },
                    child: Image.asset(IconsPath.close, height: 24, width: 24),
                  ),
                ],
              ),

              Gap(24),

              Text(
                "Email",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Color(0xFF1F2C37),
                ),
              ),

              Gap(8),

              TextFormField(
                controller: quizReportController.emailTEController,
                keyboardType: TextInputType.emailAddress,
                style: GoogleFonts.cairo(
                  fontSize: getWidth(16, maxWidth: 18),
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFEBEBEB).withValues(alpha: 0.5),
                  hintText: 'Enter your email',
                  hintStyle: GoogleFonts.cairo(
                    fontSize: getWidth(16, maxWidth: 18),
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),

                    borderSide: BorderSide(color: Color(0xFFEBEBEB), width: 1.5),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(color: Color(0xFFEBEBEB), width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(color: Color(0xFFEBEBEB), width: 1.5),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(color: Color(0xFFEBEBEB), width: 1.5),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(color: Color(0xFFEBEBEB), width: 1.5),
                  ),
                  errorText: null, // don’t show errorText inside field to avoid duplicate
                ),
              ),

              Gap(16),

              Text(
                "Description",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Color(0xFF1F2C37),
                ),
              ),

              Gap(8),

              TextFormField(
                controller: quizReportController.detailsTEController,

                maxLines: 4,

                style: GoogleFonts.cairo(
                  fontSize: getWidth(16, maxWidth: 18),
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFEBEBEB).withValues(alpha: 0.5),
                  hintText: 'Description',
                  hintStyle: GoogleFonts.cairo(
                    fontSize: getWidth(16, maxWidth: 18),
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),

                    borderSide: BorderSide(color: Color(0xFFEBEBEB), width: 1.5),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFEBEBEB), width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFEBEBEB), width: 1.5),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFEBEBEB), width: 1.5),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFEBEBEB), width: 1.5),
                  ),
                  errorText: null,
                ),
              ),

              Gap(24),

              CustomSubmitButton(text: "Submit", onTap: () async{
                await quizReportController.createQuizReport(questionId: questionId);
              }, radius: 33),
            ],
          ),
        ),
      );
    },
  );
}
