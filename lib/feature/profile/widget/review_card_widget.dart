import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/feature/review/controller/review_controller.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/global_widget/custom_text.dart';
import '../../questions_flow/question_check.dart';
import '../../review/widget/review_item.dart';

class ReviewCardWidget extends StatefulWidget {
  const ReviewCardWidget({super.key});

  @override
  State<ReviewCardWidget> createState() => _ReviewCardWidgetState();
}

class _ReviewCardWidgetState extends State<ReviewCardWidget> {
  final ReviewController controller = Get.put(ReviewController());

  @override
  void initState() {
    super.initState();
    controller.getReview();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(
          child: SpinKitCircle(size: 80, color: AppColors.primaryColor),
        );
      }

      if (controller.questionList.isEmpty) {
        return Center(
          child: CustomText(
            text: "لم يتم العثور على البيانات",
            fontWeight: FontWeight.w700,
            fontSize: getWidth(24),
          ),
        );
      }
      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            CustomText(
              text: "مراجعة",
              fontWeight: FontWeight.w500,
              fontSize: getWidth(20),
              color: AppColors.primaryTextColor,
            ),
            SizedBox(height: getHeight(16)),

            /// ✅ ListView inside scroll view: shrinkWrap + disable scroll
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.questionList.length,
              itemBuilder: (context, index) {
                final item = controller.questionList[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: GestureDetector(
                    onTap: () {
                      controller.singleQuestionList.value = [item];
                      Get.to(
                        QuestionCheck(
                          questions: controller.singleQuestionList,
                          isSingleReview: true,
                          isReviewList: false,
                        ),
                      );
                    },
                    child: ReviewItem(
                      title: item.title ?? "No Title",

                      imagePath: item.document ?? "",
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      );
    });
  }
}
