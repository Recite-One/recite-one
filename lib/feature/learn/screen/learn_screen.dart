import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/feature/learn/onboarding/onboarding_learn.dart';
import 'package:najwa_brighach/feature/learn/screen/get_certificate_screen.dart';
import '../../../core/const/icons_path.dart';
import '../../questions_flow/question_check.dart';
import '../additional_screen/screen/started_steak_screen.dart';
import '../controller/learn_controller.dart';
import '../test_skill_check_point/screen/test_skill_screen.dart';
import '../widget/chapter_card2.dart';
import '../widget/chapter_card_1.dart';
import '../widget/custom_lesson_dialog.dart';
import '../widget/learn_appbar.dart';
import '../widget/level_progress_selector.dart';
import '../widget/show_my_bottomsheet.dart';
import 'final_test_screen.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  late LearnController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(LearnController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getAllChapter();
      controller.getBookmarkList();
    });
  }

  @override
  Widget build(BuildContext context) {
    controller.getAllChapter();
    return Scaffold(
      backgroundColor: AppColors.scaffoldBgColor,
      // appBar: LearnAppbar(),
      body: NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification notification) {
          return true;
        },

        child: Obx(() {
          if (controller.isLoading.value) {
            return Center(
              child: SpinKitCircle(size: 65, color: AppColors.primaryColor),
            );
          }

          // Handle empty data
          final data = controller.testAppModel.value.data;
          if (data == null || data.isEmpty) {
            return Center(
              child: CustomText(text: "لم يتم العثور على البيانات"),
            );
          }
          return Container(
            padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
            child: Align(
              alignment: Alignment.centerRight,
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                
                    Obx(() {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Get.toNamed(AppRoutes.startedSteakScreen);
                              },
                              child: Image.asset(
                                IconsPath.fire,
                                height: getHeight(60),
                                width: getWidth(35),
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
                
                    LevelProgressSelector(
                      selectedLevel: controller.selectedLevel,
                      levels: controller.levels,
                      progress: controller.progress,
                      onLevelSelected: controller.selectLevel,
                    ),
                
                    Obx(() {
                      return Expanded(
                        child: ScrollConfiguration(
                          behavior: ScrollConfiguration.of(
                            context,
                          ).copyWith(overscroll: false, scrollbars: false),
                          child: ListView.builder(
                            physics: const ClampingScrollPhysics(),
                            itemCount: controller.testAppModel.value.data?.length,
                            itemBuilder: (context, chapterIndex) {
                              return Obx(() {
                                var data = controller.testAppModel.value.data;
                
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    // Chapter Title
                                    data?[chapterIndex].type == "FINALCHECHPOINT"
                                        ? Stack(
                                            children: [
                                              Container(
                                                margin:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 20,
                                                    ),
                                                child: Stack(
                                                  children: [
                                                    Image.asset(
                                                      IconsPath.lastPointer,
                                                    ),
                
                                                    Positioned(
                                                      top: getHeight(16),
                                                      right: getWidth(110),
                                                      left: getWidth(10),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment.end,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .end,
                                                        children: [
                                                          CustomText(
                                                            text:
                                                                "محطة العُبور للمستوى المتوسط",
                                                            fontSize: getWidth(
                                                              22,
                                                            ),
                                                            fontWeight:
                                                                FontWeight.w900,
                                                            color: AppColors
                                                                .primaryTextColor,
                                                            textDirection:
                                                                TextDirection.rtl,
                                                          ),
                                                          SizedBox(
                                                            height: getHeight(8),
                                                          ),
                
                                                          CustomText(
                                                            text:
                                                                "بفضل الله أكملت المستوى المبتدئ من رواية ورش عن نافع. اختبر مهاراتك وتوّج إنجازك بشهادة Recite One.",
                                                            fontSize: getWidth(
                                                              18,
                                                            ),
                                                            color: AppColors
                                                                .primaryTextColor,
                                                            textAlign:
                                                                TextAlign.right,
                                                            textDirection:
                                                                TextDirection.rtl,
                                                            maxLines: 3,
                                                            textOverflow:
                                                                TextOverflow
                                                                    .visible,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                
                                                    Positioned(
                                                      bottom: getHeight(12),
                                                      left: 0,
                                                      right: 0,
                                                      child: Align(
                                                        alignment: Alignment
                                                            .bottomCenter,
                
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            if ((data?[chapterIndex]
                                                                    .chapterLock ??
                                                                false)) {
                                                              EasyLoading.instance
                                                                ..loadingStyle =
                                                                    EasyLoadingStyle
                                                                        .custom
                                                                ..indicatorColor =
                                                                    Colors.white
                                                                ..maskType =
                                                                    EasyLoadingMaskType
                                                                        .none
                                                                ..toastPosition =
                                                                    EasyLoadingToastPosition
                                                                        .bottom
                                                                ..textColor =
                                                                    Colors.white
                                                                ..fontSize = 24.0
                                                                ..backgroundColor =
                                                                    AppColors.red;
                                                              final lesson =
                                                                  data?[chapterIndex]
                                                                      .lessons
                                                                      ?.first;
                                                              if (controller
                                                                  .isLifeTimeBlock
                                                                  .value) {
                                                                // Get.to(GetCertificateScreen(percentage: "100"));

                                                                Get.snackbar(
                                                                  "",
                                                                  // title (leave empty if you want)
                                                                  "أيام ${controller.countDown}  إعادة    بعد",
                                                                  snackPosition:
                                                                      SnackPosition
                                                                          .BOTTOM,
                                                                  backgroundColor:
                                                                      Colors.red,
                                                                  colorText:
                                                                      Colors
                                                                          .white,
                                                                  margin:
                                                                      EdgeInsets.only(
                                                                        left: 16,
                                                                        right: 16,
                                                                      ),
                                                                  borderRadius:
                                                                      10,
                                                                  duration:
                                                                      const Duration(
                                                                        seconds:
                                                                            4,
                                                                      ),
                                                                  messageText: Directionality(
                                                                    textDirection:
                                                                        TextDirection
                                                                            .rtl,
                                                                    child: CustomText(
                                                                      text:
                                                                          " لا يمكنك إعادة الاختبار، لقد حصلت على الشهادة.",
                                                                      fontSize:
                                                                          getWidth(
                                                                            24,
                                                                          ),
                                                                      color: AppColors
                                                                          .white,

                                                                      textDirection:
                                                                          TextDirection
                                                                              .rtl,
                                                                    ),
                                                                  ),
                                                                );
                                                                return;
                                                              }
                                                              if (!(controller
                                                                  .isBlock
                                                                  .value)) {
                                                                Get.to(
                                                                  FinalTestScreen(
                                                                    lessonId:
                                                                        lesson
                                                                            ?.lessonId ??
                                                                        "",
                                                                    questions:
                                                                        lesson
                                                                            ?.questions ??
                                                                        [],
                                                                    isFinalCheckpoint:
                                                                        "FinalCheckpoint",
                                                                  ),
                                                                );
                                                              } else {
                                                                // Get.to(
                                                                //   FinalTestScreen(
                                                                //     lessonId:
                                                                //     lesson
                                                                //         ?.lessonId ??
                                                                //         "",
                                                                //     questions:
                                                                //     lesson
                                                                //         ?.questions ??
                                                                //         [],
                                                                //     isFinalCheckpoint:
                                                                //     "FinalCheckpoint",
                                                                //   ),
                                                                // );
                                                                //
                                                                //
                                                                Get.snackbar(
                                                                  "",
                
                                                                  " ",
                                                                  snackPosition:
                                                                      SnackPosition
                                                                          .BOTTOM,
                                                                  backgroundColor:
                                                                      Colors.red,
                                                                  colorText:
                                                                      Colors
                                                                          .white,
                                                                  margin:
                                                                      EdgeInsets.only(
                                                                        left: 16,
                                                                        right: 16,
                                                                      ),
                                                                  borderRadius:
                                                                      10,
                                                                  duration:
                                                                      const Duration(
                                                                        seconds:
                                                                            4,
                                                                      ),
                                                                  messageText: Directionality(
                                                                    textDirection:
                                                                        TextDirection
                                                                            .rtl,
                                                                    child: CustomText(
                                                                      text:
                                                                          " يمكنك إعادة اختبار الشهادة النهائي بعد ${controller.countDown} أيام ",
                
                                                                      fontSize:
                                                                          getWidth(
                                                                            24,
                                                                          ),
                                                                      color: AppColors
                                                                          .white,
                
                                                                      textDirection:
                                                                          TextDirection
                                                                              .rtl,
                                                                    ),
                                                                  ),
                                                                );
                                                              }
                
                                                              return;
                                                            } else {
                                                              EasyLoading.instance
                                                                ..loadingStyle =
                                                                    EasyLoadingStyle
                                                                        .custom
                                                                ..indicatorColor =
                                                                    Colors.white
                                                                ..maskType =
                                                                    EasyLoadingMaskType
                                                                        .none
                                                                ..toastPosition =
                                                                    EasyLoadingToastPosition
                                                                        .bottom
                                                                ..textColor =
                                                                    Colors.white
                                                                ..fontSize = 24.0
                                                                ..backgroundColor =
                                                                    AppColors.red;
                
                                                              EasyLoading.showError(
                                                                "يجب إتمام جميع الفصول قبل أداء اختبار الشهادة النهائي",
                                                                duration:
                                                                    const Duration(
                                                                      seconds: 2,
                                                                    ),
                                                              );
                                                            }
                                                          },
                                                          child: Container(
                                                            margin:
                                                                EdgeInsets.only(
                                                                  right: getWidth(
                                                                    40,
                                                                  ),
                                                                ),
                                                            alignment:
                                                                Alignment.center,
                                                            padding:
                                                                EdgeInsets.symmetric(
                                                                  horizontal: 10,
                                                                  vertical: 8,
                                                                ),
                                                            width: getWidth(170),
                                                            // fixed width
                
                                                            // give some height
                                                            decoration: BoxDecoration(
                                                              color: AppColors
                                                                  .primaryColor,
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    24,
                                                                  ),
                                                            ),
                
                                                            child: CustomText(
                                                              text:
                                                                  "ابدأ الاختبار",
                                                              color:
                                                                  AppColors.white,
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                              fontSize: getWidth(
                                                                20,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                
                                              Positioned(
                                                right: getWidth(52),
                                                top: getHeight(0),
                                                child: Container(
                                                  height: getHeight(56),
                                                  width: getWidth(4),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(12),
                                                          bottomRight:
                                                              Radius.circular(12),
                                                        ),
                                                    gradient:
                                                        data![chapterIndex]
                                                                .chapterLock ??
                                                            false
                                                        ? LinearGradient(
                                                            colors: [
                                                              Color(0xFF2DEB77),
                                                              // Top
                                                              Color(0xFF2DA1EB),
                                                              Color(0xFF2DA1EB),
                                                              // Bottom
                                                            ],
                                                            begin: Alignment
                                                                .topCenter,
                                                            end: Alignment
                                                                .bottomCenter,
                                                          )
                                                        : LinearGradient(
                                                            colors: [
                                                              AppColors
                                                                  .chapterBordar,
                                                              // Top
                                                              AppColors
                                                                  .chapterBordar,
                                                              // Bottom
                                                            ],
                                                            begin: Alignment
                                                                .topCenter,
                                                            end: Alignment
                                                                .bottomCenter,
                                                          ),
                                                    color:
                                                        AppColors.chapterBordar,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        : Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Container(
                                                margin: EdgeInsets.only(top: 20),
                                                //${controller.testAppModel.value.data?[chapterIndex].title}
                                                child: CustomText(
                                                  text:
                                                      "${data?[chapterIndex].title}",
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: getWidth(28),
                                                  color:
                                                      AppColors.primaryTextColor,
                                                ),
                                              ),
                                              SizedBox(height: getHeight(6)),
                
                                              // Chapter Progress
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  CustomText(
                                                    text: " من الدروس المُكتملة",
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: getWidth(16),
                                                    color: AppColors
                                                        .primaryTextColor,
                                                  ),
                                                  CustomText(
                                                    text:
                                                        "  ${controller.testAppModel.value.data?[chapterIndex].lessons?.length ?? 0}/${data?[chapterIndex].completedLessons}",
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: getWidth(14),
                                                    color: AppColors
                                                        .primaryTextColor,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: getHeight(24)),
                                            ],
                                          ),
                                    // Lessons
                                    ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount:
                                          data?[chapterIndex].lessons?.length,
                                      itemBuilder: (context, lessonIndex) {
                                        final isCheckFirstIndex =
                                            chapterIndex == 0 && lessonIndex == 0;
                
                                        return Obx(() {
                                          final lessonCount = controller
                                              .testAppModel
                                              .value
                                              .data?[chapterIndex]
                                              .lessons
                                              ?.length;
                
                                          final isSecondLastIndex =
                                              lessonCount! > 1 &&
                                              lessonIndex == lessonCount - 2;
                
                                          void resetFlagOnPop() {
                                            controller.resetBottomSheetFlag();
                                          }
                
                                          return PopScope(
                                            canPop: true,
                                            onPopInvokedWithResult:
                                                (bool didPop, dynamic result) {
                                                  resetFlagOnPop();
                                                },
                                            child: Obx(() {
                                              final shouldShowBottomSheet =
                                                  (chapterIndex > 0 &&
                                                  (data?[chapterIndex]
                                                          .chapterLock ??
                                                      false) &&
                                                  !(data?[chapterIndex]
                                                          .lessons?[lessonIndex]
                                                          .unlocked ??
                                                      false) &&
                                                  lessonIndex == 0 &&
                                                  !(data?[chapterIndex].type ==
                                                      "FINALCHECHPOINT"));
                
                                              if (shouldShowBottomSheet &&
                                                  controller
                                                      .hasShownBottomSheet
                                                      .isFalse &&
                                                  ModalRoute.of(
                                                        context,
                                                      )?.isCurrent ==
                                                      true) {
                                                controller
                                                        .hasShownBottomSheet
                                                        .value =
                                                    true;
                                                WidgetsBinding.instance
                                                    .addPostFrameCallback((_) {
                                                      if (context.mounted) {
                                                        showMyBottomSheet(
                                                          context,
                                                          lessonId:
                                                              data?[chapterIndex]
                                                                  .lessons?[lessonIndex]
                                                                  .lessonId,
                                                          questions:
                                                              data?[chapterIndex]
                                                                  .lessons?[lessonIndex]
                                                                  .questions ??
                                                              [],
                                                          chapterNumber:
                                                              (chapterIndex + 1)
                                                                  .toString(),
                                                        );
                                                      }
                                                    });
                                              }
                
                                              return Column(
                                                children: [
                                                  if (controller
                                                              .lessonIdBrother
                                                              .value ==
                                                          data?[chapterIndex]
                                                              .lessons?[lessonIndex]
                                                              .lessonId &&
                                                      !(data?[chapterIndex]
                                                              .lessons?[lessonIndex]
                                                              .unlocked ??
                                                          false))
                                                    CustomLessonDialog(
                                                      title: "لِنبدأ الدَّرس",
                                                      onTap: () {
                                                        controller
                                                                .lessonIdBrother
                                                                .value =
                                                            "";
                
                                                        if (!(data?[chapterIndex]
                                                                .lessons?[lessonIndex]
                                                                .unlocked ??
                                                            false)) {
                                                          Get.to(
                                                            OnboardingLearn(
                                                              lessonId:
                                                                  data?[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .lessonId ??
                                                                  "",
                                                              questions:
                                                                  data?[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .questions ??
                                                                  [],
                                                            ),
                                                          );
                                                        } else {
                                                          Get.to(
                                                            QuestionCheck(
                                                              lessonId:
                                                                  data?[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .lessonId ??
                                                                  "",
                                                              questions:
                                                                  data?[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .questions ??
                                                                  [],
                                                            ),
                                                          );
                                                        }
                                                      },
                                                    ),
                
                                                  // Restart dialog
                                                  if (controller
                                                          .restartLesson
                                                          .value ==
                                                      data?[chapterIndex]
                                                          .lessons?[lessonIndex]
                                                          .lessonId)
                                                    CustomLessonDialog(
                                                      title: "إعادة الدرس",
                                                      onTap: () {
                                                        controller
                                                                .restartLesson
                                                                .value =
                                                            "";
                                                        Get.to(
                                                          QuestionCheck(
                                                            lessonId:
                                                                data?[chapterIndex]
                                                                    .lessons?[lessonIndex]
                                                                    .lessonId ??
                                                                "",
                                                            questions:
                                                                data?[chapterIndex]
                                                                    .lessons?[lessonIndex]
                                                                    .questions ??
                                                                [],
                                                          ),
                                                        );
                                                      },
                                                    ),
                
                                                  if (controller
                                                              .testAppModel
                                                              .value
                                                              .data?[chapterIndex]
                                                              .type ==
                                                          "CHAPTER" &&
                                                      data?[chapterIndex]
                                                              .lessons?[lessonIndex]
                                                              .type ==
                                                          "LESSON")
                                                    Stack(
                                                      clipBehavior: Clip.none,
                                                      children: [
                                                        AbsorbPointer(
                                                          absorbing:
                                                              controller
                                                                      .lessonIdBrother
                                                                      .value ==
                                                                  data?[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .lessonId ||
                                                              controller
                                                                      .restartLesson
                                                                      .value ==
                                                                  data?[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .lessonId,
                                                          child: GestureDetector(
                                                            onTap: () {
                                                              bool
                                                              isDialogShowing =
                                                                  controller
                                                                          .lessonIdBrother
                                                                          .value ==
                                                                      data?[chapterIndex]
                                                                          .lessons?[lessonIndex]
                                                                          .lessonId ||
                                                                  controller
                                                                          .restartLesson
                                                                          .value ==
                                                                      data?[chapterIndex]
                                                                          .lessons?[lessonIndex]
                                                                          .lessonId;
                
                                                              if (isDialogShowing) {
                                                                controller
                                                                        .lessonIdBrother
                                                                        .value =
                                                                    "";
                                                                controller
                                                                        .restartLesson
                                                                        .value =
                                                                    "";
                                                                return;
                                                              }
                
                                                              if (!(data?[chapterIndex]
                                                                          .lessons?[lessonIndex]
                                                                          .unlocked ??
                                                                      false) &&
                                                                  isCheckFirstIndex) {
                                                                controller
                                                                        .lessonIdBrother
                                                                        .value =
                                                                    data?[chapterIndex]
                                                                        .lessons?[lessonIndex]
                                                                        .lessonId ??
                                                                    '';
                                                              } else {
                                                                if (data![chapterIndex]
                                                                        .lessons?[lessonIndex]
                                                                        .completed ??
                                                                    false) {
                                                                  controller
                                                                          .restartLesson
                                                                          .value =
                                                                      data[chapterIndex]
                                                                          .lessons?[lessonIndex]
                                                                          .lessonId ??
                                                                      "";
                                                                }
                
                                                                if ((data[chapterIndex]
                                                                            .lessons?[lessonIndex]
                                                                            .unlocked ??
                                                                        false) &&
                                                                    !(data[chapterIndex]
                                                                            .lessons?[lessonIndex]
                                                                            .completed ??
                                                                        false)) {
                                                                  Get.to(
                                                                    QuestionCheck(
                                                                      lessonId: data[chapterIndex]
                                                                          .lessons?[lessonIndex]
                                                                          .lessonId,
                                                                      questions:
                                                                          data[chapterIndex]
                                                                              .lessons?[lessonIndex]
                                                                              .questions ??
                                                                          [],
                                                                    ),
                                                                  );
                                                                }
                                                              }
                                                            },
                                                            child: ChapterCard1(
                                                              isCheckShow:
                                                                  data?[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .completelyWithPercentageStatus,
                                                              lessonIndex:
                                                                  lessonIndex,
                                                              isFirstLesson:
                                                                  chapterIndex ==
                                                                      0 &&
                                                                  lessonIndex ==
                                                                      0,
                                                              context: context,
                                                              title:
                                                                  data?[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .title ??
                                                                  "",
                                                              imagePath:
                                                                  data?[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .image ??
                                                                  "",
                                                              isCheck:
                                                                  data?[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .completed ??
                                                                  false,
                                                              isLock: data?[chapterIndex]
                                                                  .lessons?[lessonIndex]
                                                                  .unlocked,
                                                              isCheckFirstIndex:
                                                                  isCheckFirstIndex,
                                                              isLastIndexCheck:
                                                                  isSecondLastIndex,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                
                                                  if (data?[chapterIndex].type ==
                                                          "CHAPTER" &&
                                                      data?[chapterIndex]
                                                              .lessons?[lessonIndex]
                                                              .type ==
                                                          "CHECHPOINT")
                                                    Column(
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () {
                                                            if (data[chapterIndex]
                                                                    .lessons?[lessonIndex]
                                                                    .unlocked ??
                                                                false) {
                                                              Get.to(
                                                                TestSkillScreen(
                                                                  lessonId: data[chapterIndex]
                                                                      .lessons?[lessonIndex]
                                                                      .lessonId,
                                                                  questions:
                                                                      data[chapterIndex]
                                                                          .lessons?[lessonIndex]
                                                                          .questions ??
                                                                      [],
                                                                  isCheckpoint:
                                                                      "Checkpoint",
                                                                ),
                                                              );
                                                            }
                                                          },
                                                          child: ChapterCard2(
                                                            isFinalCheck:
                                                                data?[chapterIndex]
                                                                    .lessons?[lessonIndex]
                                                                    .completelyWithPercentageStatus ??
                                                                false,
                
                                                            context: context,
                                                            title:
                                                                data?[chapterIndex]
                                                                    .lessons?[lessonIndex]
                                                                    .title ??
                                                                "",
                                                            imagePath:
                                                                data?[chapterIndex]
                                                                    .lessons?[lessonIndex]
                                                                    .image ??
                                                                "",
                                                            isCheck:
                                                                data?[chapterIndex]
                                                                    .lessons?[lessonIndex]
                                                                    .completed ??
                                                                false,
                                                            isGreen:
                                                                data?[chapterIndex]
                                                                    .lessons?[lessonIndex]
                                                                    .unlocked ??
                                                                false,
                                                            isLock:
                                                                data?[chapterIndex]
                                                                    .lessons?[lessonIndex]
                                                                    .unlocked ??
                                                                false,
                                                            length:
                                                                data![chapterIndex]
                                                                    .lessons!
                                                                    .length,
                                                            chapterLength:
                                                                (data.length -
                                                                    2) ==
                                                                chapterIndex,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                ],
                                              );
                                            }),
                                          );
                                        });
                                      },
                                    ),
                                  ],
                                );
                              });
                            },
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

////
