// // import 'package:confetti/confetti.dart';
// // import 'package:flutter/material.dart';
// // import 'package:najwa_brighach/core/const/app_sizes.dart';
// // import 'package:najwa_brighach/core/const/icons_path.dart';
// // import 'package:get/get.dart';
// // import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
// // import 'package:najwa_brighach/core/global_widget/custom_text.dart';
// // import 'package:najwa_brighach/core/global_widget/custom_textfield.dart';
// // import 'package:najwa_brighach/core/route/route.dart';
// // import '../../../core/const/app_colors.dart';
// // import '../controller/learn_controller.dart';
// // import '../controller/question_controller.dart';
// // import '../model/learn_model.dart';
// // import '../widget/blurred_video_player.dart';
// //
// // class QuestionsScreen extends StatelessWidget {
// //   final String last;
// //
// //   QuestionsScreen({super.key, this.last = ""});
// //
// //   final String videoUrl = 'https://storage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4';
// //
// //   final controller = Get.put(VideoQuestionPlayer());
// //   final learnController = Get.put(LearnController());
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final args = Get.arguments;
// //     final List<Question> questions = (args['question'] as List).cast<Question>();
// //
// //     controller.initVideo(videoUrl);
// //
// //     return Scaffold(
// //       body: SafeArea(
// //         child: Stack(
// //           children: [
// //             Container(
// //               padding: EdgeInsets.only(left: getWidth(24), right: getWidth(24), top: getHeight(16)),
// //               child: Column(
// //                 children: [
// //                   Row(
// //                     children: [
// //                       GestureDetector(
// //                         onTap: () {
// //                           controller.showPopup();
// //                         },
// //                         child: Image.asset(
// //                           IconsPath.light,
// //                           height: getHeight(24),
// //                           width: getWidth(24),
// //                         ),
// //                       ),
// //                       SizedBox(width: getWidth(16)),
// //                       Expanded(
// //                         child: Obx(
// //                           () => ClipRRect(
// //                             borderRadius: BorderRadius.circular(20),
// //                             child: LinearProgressIndicator(
// //                               value: controller.progress.value,
// //                               minHeight: 12,
// //                               backgroundColor: const Color(0xFFE1E7ED),
// //                               valueColor: const AlwaysStoppedAnimation<Color>(AppColors.indicator),
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                       SizedBox(width: getWidth(16)),
// //                       GestureDetector(
// //                         onTap: () {
// //                           showExitDialog(context);
// //                         },
// //                         child: Image.asset(
// //                           IconsPath.cross,
// //                           height: getHeight(24),
// //                           width: getWidth(24),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //
// //                   SizedBox(height: getHeight(24)),
// //
// //                   Stack(
// //                     alignment: Alignment.topRight,
// //                     children: [
// //                       BlurredVideoPlayer(controller: controller),
// //                       Positioned(
// //                         top: 8,
// //                         right: 8,
// //                         child: GestureDetector(
// //                           onTap: () {},
// //                           child: Container(
// //                             height: 32,
// //                             width: 32,
// //                             decoration: BoxDecoration(
// //                               shape: BoxShape.circle,
// //                               border: Border.all(width: 2, color: AppColors.primaryColor),
// //                             ),
// //                             alignment: Alignment.center,
// //                             padding: EdgeInsets.only(left: 1, bottom: 4, top: 1),
// //                             child: Icon(Icons.bookmark_outline, color: AppColors.primaryColor),
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //
// //                   SizedBox(height: getHeight(40)),
// //
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.center,
// //                     children: [
// //                       CustomText(
// //                         text: "\"Salut\" ",
// //                         fontWeight: FontWeight.bold,
// //                         fontSize: getWidth(20),
// //                         color: AppColors.primaryTextColor,
// //                       ),
// //                       CustomText(
// //                         text: "means \"hi.\"",
// //                         fontWeight: FontWeight.w400,
// //                         fontSize: getWidth(20),
// //                         color: AppColors.primaryTextColor,
// //                       ),
// //                     ],
// //                   ),
// //                   SizedBox(height: getHeight(24)),
// //
// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child: Obx(
// //                           () => GestureDetector(
// //                             onTap: () => controller.selectedIndex.value = 0,
// //                             child: Container(
// //                               alignment: Alignment.center,
// //                               padding: EdgeInsets.symmetric(vertical: 21),
// //                               decoration: BoxDecoration(
// //                                 color: controller.selectedIndex.value == 0
// //                                     ? AppColors.primaryColor
// //                                     : AppColors.scaffoldBgColor,
// //                                 borderRadius: BorderRadius.circular(12),
// //                                 border: Border.all(color: AppColors.bordar2EB),
// //                               ),
// //                               child: CustomText(
// //                                 text: "True",
// //                                 color: controller.selectedIndex.value == 0
// //                                     ? Colors.white
// //                                     : AppColors.primaryTextColor,
// //                                 fontWeight: FontWeight.w400,
// //                                 fontSize: getWidth(14),
// //                               ),
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //
// //                       SizedBox(width: getWidth(16)),
// //
// //                       Expanded(
// //                         child: Obx(
// //                           () => GestureDetector(
// //                             onTap: () {
// //                               controller.selectedIndex.value = 1;
// //                               controller.playConfetti();
// //                             },
// //                             child: Container(
// //                               alignment: Alignment.center,
// //                               padding: EdgeInsets.symmetric(vertical: 21),
// //                               decoration: BoxDecoration(
// //                                 color: controller.selectedIndex.value == 1
// //                                     ? AppColors.primaryColor
// //                                     : AppColors.scaffoldBgColor,
// //                                 borderRadius: BorderRadius.circular(12),
// //                                 border: Border.all(color: AppColors.bordar2EB),
// //                               ),
// //                               child: CustomText(
// //                                 text: "False",
// //                                 color: controller.selectedIndex.value == 1
// //                                     ? Colors.white
// //                                     : AppColors.primaryTextColor,
// //                                 fontWeight: FontWeight.w400,
// //                                 fontSize: getWidth(16),
// //                               ),
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //
// //                   ConfettiWidget(
// //                     confettiController: controller.confettiController,
// //                     blastDirectionality: BlastDirectionality.explosive,
// //                     numberOfParticles: 30,
// //                     shouldLoop: false,
// //                   ),
// //
// //                   Spacer(),
// //
// //                   Obx(
// //                     () => CustomSubmitButton(
// //                       text: "Continue",
// //                       onTap: () {
// //                         if (controller.selectedIndex.value >= 0) {
// //                           showConfirmBottomSheet(context);
// //                         }
// //                       },
// //                       bgColor: controller.selectedIndex.value < 0
// //                           ? AppColors.buttonHideColor
// //                           : AppColors.primaryColor,
// //                       border: AppColors.white,
// //                     ),
// //                   ),
// //
// //                   SizedBox(height: getHeight(24)),
// //                 ],
// //               ),
// //             ),
// //
// //             // The popup
// //             Obx(() {
// //               if (!controller.isPopupVisible.value) return SizedBox.shrink();
// //               return Positioned(
// //                 top: getHeight(50),
// //                 left: getWidth(24),
// //                 child: Material(
// //                   elevation: 2,
// //                   borderRadius: BorderRadius.circular(16),
// //                   child: Container(
// //                     width: 300,
// //                     padding: EdgeInsets.all(12),
// //                     color: Colors.white,
// //                     child: Text("Start with greetings — they’re the easiest to remember"),
// //                   ),
// //                 ),
// //               );
// //             }),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   // The rest of your code unchanged:
// //   void showReportMistakeBottomSheet(BuildContext context) {
// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor: AppColors.scaffoldBgColor,
// //       builder: (context) {
// //         return Container(
// //           width: double.infinity,
// //           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
// //           decoration: BoxDecoration(
// //             color: Colors.white,
// //             borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
// //           ),
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   GestureDetector(
// //                     onTap: () {
// //                       Navigator.of(context).pop();
// //                     },
// //                     child: Image.asset(IconsPath.cross, height: getHeight(24), width: getWidth(24)),
// //                   ),
// //                   SizedBox(width: getWidth(16)),
// //                   CustomText(
// //                     text: "Report a mistake",
// //                     color: AppColors.primaryTextColor,
// //                     fontWeight: FontWeight.w400,
// //                     fontSize: getWidth(16),
// //                   ),
// //                 ],
// //               ),
// //               SizedBox(height: getWidth(20)),
// //               CustomTextfield(
// //                 controller: controller.emailController,
// //                 hintext: "Enter your email",
// //                 title: "Email",
// //               ),
// //               SizedBox(height: getHeight(20)),
// //               CustomTextfield(
// //                 maxLines: 6,
// //                 minLines: 3,
// //                 radius: 10,
// //                 controller: controller.descriptionController,
// //                 hintext: "Description...",
// //                 title: "Description",
// //               ),
// //               SizedBox(height: getWidth(20)),
// //               CustomSubmitButton(text: "Submit", onTap: () {}),
// //               SizedBox(height: getWidth(60)),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }
// //
// //   void showConfirmBottomSheet(BuildContext context) {
// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor: AppColors.scaffoldBgColor,
// //       builder: (context) {
// //         return Container(
// //           width: double.infinity,
// //           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
// //           decoration: BoxDecoration(
// //             color: Colors.white,
// //             borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
// //           ),
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               Image.asset(IconsPath.timer, height: getHeight(80), width: getWidth(120)),
// //               SizedBox(height: getWidth(20)),
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   CustomText(
// //                     text: "\"Salut\" ",
// //                     fontWeight: FontWeight.bold,
// //                     fontSize: getWidth(20),
// //                     color: AppColors.primaryTextColor,
// //                   ),
// //                   CustomText(
// //                     text: "means \"hi.\"",
// //                     fontWeight: FontWeight.w400,
// //                     fontSize: getWidth(20),
// //                     color: AppColors.primaryTextColor,
// //                   ),
// //                 ],
// //               ),
// //               SizedBox(height: getHeight(8)),
// //               Container(
// //                 padding: EdgeInsets.all(12),
// //                 decoration: BoxDecoration(
// //                   borderRadius: BorderRadius.circular(12),
// //                   color: AppColors.chapterSelect,
// //                 ),
// //                 child: Column(
// //                   mainAxisAlignment: MainAxisAlignment.end,
// //                   crossAxisAlignment: CrossAxisAlignment.end,
// //                   children: [
// //                     CustomText(
// //                       text: "What's been happening on your end?",
// //                       color: AppColors.primaryTextColor,
// //                       fontWeight: FontWeight.w500,
// //                       fontSize: getWidth(16),
// //                     ),
// //                     SizedBox(height: getWidth(6)),
// //                     CustomText(
// //                       text: controller.selectedIndex.value == 0 ? "True" : "False",
// //                       color: AppColors.primaryTextColor,
// //                       fontWeight: FontWeight.w400,
// //                       fontSize: getWidth(14),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               SizedBox(height: getWidth(12)),
// //               CustomText(
// //                 text: "Salut is an informal French greeting that means hi.",
// //                 color: AppColors.primaryTextColor,
// //                 fontWeight: FontWeight.w400,
// //                 fontSize: getWidth(14),
// //               ),
// //               SizedBox(height: getWidth(48)),
// //               CustomSubmitButton(
// //                 text: "Continue",
// //                 onTap: () async {
// //                   controller.videoPlayerController.pause();
// //
// //                   if (last == "last") {
// //                     Get.toNamed(AppRoutes.checkPointScoreScreen)?.then((_) {
// //                       Navigator.pop(context);
// //                     });
// //                   } else {
// //                     Get.toNamed(AppRoutes.additionalScoreScreen)?.then((_) {
// //                       Navigator.pop(context);
// //                     });
// //                   }
// //                 },
// //               ),
// //
// //               SizedBox(height: getWidth(20)),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }
// //
// //   void showExitDialog(BuildContext context) {
// //     showDialog(
// //       context: context,
// //       builder: (context) => AlertDialog(
// //         backgroundColor: Colors.white,
// //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// //         content: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             Container(
// //               padding: EdgeInsets.only(left: 50, right: 50, top: 16),
// //               child: CustomText(
// //                 textAlign: TextAlign.center,
// //                 text: "Are you sure you want to quit the lesson?",
// //                 fontSize: getWidth(16),
// //                 fontWeight: FontWeight.w600,
// //                 color: AppColors.primaryTextColor,
// //               ),
// //             ),
// //             SizedBox(height: getHeight(4)),
// //             CustomText(
// //               textAlign: TextAlign.center,
// //               text: "Your progress won't be saved.",
// //               fontSize: getWidth(14),
// //               fontWeight: FontWeight.w400,
// //               color: AppColors.primaryTextColor,
// //             ),
// //             SizedBox(height: getHeight(16)),
// //             Container(height: 1.2, decoration: BoxDecoration(color: AppColors.bordarE0E0)),
// //             GestureDetector(
// //               onTap: () {
// //                 Get.delete<VideoQuestionPlayer>();
// //                 Get.toNamed(AppRoutes.navBarScreen);
// //               },
// //               child: Container(
// //                 padding: EdgeInsets.symmetric(vertical: 12),
// //                 decoration: BoxDecoration(color: Colors.white),
// //                 child: CustomText(
// //                   textAlign: TextAlign.center,
// //                   text: "Quit",
// //                   fontSize: getWidth(16),
// //                   fontWeight: FontWeight.w400,
// //                   color: AppColors.red,
// //                 ),
// //               ),
// //             ),
// //             Container(height: 1, decoration: BoxDecoration(color: AppColors.bordarE0E0)),
// //             GestureDetector(
// //               onTap: () {
// //                 Navigator.of(context).pop();
// //               },
// //               child: Container(
// //                 padding: EdgeInsets.only(top: 12, bottom: 12),
// //                 decoration: BoxDecoration(color: Colors.white),
// //                 child: CustomText(
// //                   textAlign: TextAlign.center,
// //                   text: "Continue learning",
// //                   fontSize: getWidth(16),
// //                   fontWeight: FontWeight.w400,
// //                   color: AppColors.primaryColor,
// //                 ),
// //               ),
// //             ),
// //             SizedBox(height: getHeight(16)),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// =======
// import 'package:confetti/confetti.dart';
// import 'package:flutter/material.dart';
// import 'package:najwa_brighach/core/const/app_sizes.dart';
// import 'package:najwa_brighach/core/const/icons_path.dart';
// import 'package:get/get.dart';
// import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
// import 'package:najwa_brighach/core/global_widget/custom_text.dart';
// import 'package:najwa_brighach/core/global_widget/custom_textfield.dart';
// import 'package:najwa_brighach/core/route/route.dart';
// import 'package:video_player/video_player.dart';
// import '../../../core/const/app_colors.dart';
// import '../controller/learn_controller.dart';
// import '../controller/question_controller.dart';
// import '../model/learn_model.dart';
// import '../widget/blurred_video_player.dart';
//
// class QuestionsScreen extends StatelessWidget {
//   final String last;
//
//   QuestionsScreen({super.key, this.last = ""});
//   final String videoUrl =
//       'https://storage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4';
//
//   final controller = Get.find<VideoPlayerController>();
//
//   final LearnController learnController = Get.find<LearnController>();
//
//
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     final args = Get.arguments;
//     final List<Question> questions = (args['question'] as List).cast<Question>();
//
//
//     controller.initVideo(videoUrl);
//
//     return Scaffold(
//       body: SafeArea(
//         child: Stack(
//           children: [
//             Container(
//               padding: EdgeInsets.only(
//                 left: getWidth(24),
//                 right: getWidth(24),
//                 top: getHeight(16),
//               ),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           controller.showPopup();
//                         },
//                         child: Image.asset(
//                           IconsPath.light,
//                           height: getHeight(24),
//                           width: getWidth(24),
//                         ),
//                       ),
//                       SizedBox(width: getWidth(16)),
//                       Expanded(
//                         child: Obx(
//                               () =>
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(20),
//                                 child: LinearProgressIndicator(
//                                   value: controller.progress.value,
//                                   minHeight: 12,
//                                   backgroundColor: const Color(0xFFE1E7ED),
//                                   valueColor: const AlwaysStoppedAnimation<
//                                       Color>(
//                                     AppColors.indicator,
//                                   ),
//                                 ),
//                               ),
//                         ),
//                       ),
//                       SizedBox(width: getWidth(16)),
//                       GestureDetector(
//                         onTap: () {
//                           showExitDialog(context);
//                         },
//                         child: Image.asset(
//                           IconsPath.cross,
//                           height: getHeight(24),
//                           width: getWidth(24),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   SizedBox(height: getHeight(24)),
//
//                   BlurredVideoPlayer(videoUrl: videoUrl),
//
//                   SizedBox(height: getHeight(40)),
//
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       CustomText(
//                         text: "\"Salut\" ",
//                         fontWeight: FontWeight.bold,
//                         fontSize: getWidth(20),
//                         color: AppColors.primaryTextColor,
//                       ),
//                       CustomText(
//                         text: "means \"hi.\"",
//                         fontWeight: FontWeight.w400,
//                         fontSize: getWidth(20),
//                         color: AppColors.primaryTextColor,
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: getHeight(24)),
//
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Obx(
//                               () =>
//                               GestureDetector(
//                                 onTap: () => controller.selectedIndex.value = 0,
//                                 child: Container(
//                                   alignment: Alignment.center,
//                                   padding: EdgeInsets.symmetric(vertical: 21),
//                                   decoration: BoxDecoration(
//                                     color: controller.selectedIndex.value == 0
//                                         ? AppColors.primaryColor
//                                         : AppColors.scaffoldBgColor,
//                                     borderRadius: BorderRadius.circular(12),
//                                     border: Border.all(
//                                         color: AppColors.bordar2EB),
//                                   ),
//                                   child: CustomText(
//                                     text: "True",
//                                     color: controller.selectedIndex.value == 0
//                                         ? Colors.white
//                                         : AppColors.primaryTextColor,
//                                     fontWeight: FontWeight.w400,
//                                     fontSize: getWidth(14),
//                                   ),
//                                 ),
//                               ),
//                         ),
//                       ),
//
//                       SizedBox(width: getWidth(16)),
//
//                       Expanded(
//                         child: Obx(
//                               () =>
//                               GestureDetector(
//                                 onTap: () {
//                                   controller.selectedIndex.value = 1;
//                                   controller.playConfetti();
//                                 },
//                                 child: Container(
//                                   alignment: Alignment.center,
//                                   padding: EdgeInsets.symmetric(vertical: 21),
//                                   decoration: BoxDecoration(
//                                     color: controller.selectedIndex.value == 1
//                                         ? AppColors.primaryColor
//                                         : AppColors.scaffoldBgColor,
//                                     borderRadius: BorderRadius.circular(12),
//                                     border: Border.all(
//                                         color: AppColors.bordar2EB),
//                                   ),
//                                   child: CustomText(
//                                     text: "False",
//                                     color: controller.selectedIndex.value == 1
//                                         ? Colors.white
//                                         : AppColors.primaryTextColor,
//                                     fontWeight: FontWeight.w400,
//                                     fontSize: getWidth(16),
//                                   ),
//                                 ),
//                               ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   ConfettiWidget(
//                     confettiController: controller.confettiController,
//                     blastDirectionality: BlastDirectionality.explosive,
//                     numberOfParticles: 30,
//                     shouldLoop: false,
//                   ),
//
//                   Spacer(),
//
//                   Obx(
//                         () =>
//                         CustomSubmitButton(
//                           text: "Continue",
//                           onTap: () {
//                             if (controller.selectedIndex.value >= 0) {
//                               showConfirmBottomSheet(
//                                 context,
//
//                               );
//                             }
//                           },
//                           bgColor: controller.selectedIndex.value < 0
//                               ? AppColors.buttonHideColor
//                               : AppColors.primaryColor,
//                           border: AppColors.white,
//                         ),
//                   ),
//
//                   SizedBox(height: getHeight(24)),
//                 ],
//               ),
//             ),
//
//             // The popup
//             Obx(() {
//               if (!controller.isPopupVisible.value) return SizedBox.shrink();
//               return Positioned(
//                 top: getHeight(50),
//                 left: getWidth(24),
//                 child: Material(
//                   elevation: 2,
//                   borderRadius: BorderRadius.circular(16),
//                   child: Container(
//                     width: 300,
//                     padding: EdgeInsets.all(12),
//                     color: Colors.white,
//                     child: Text(
//                       "Start with greetings — they’re the easiest to remember",
//                     ),
//                   ),
//                 ),
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // The rest of your code unchanged:
//   void showReportMistakeBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: AppColors.scaffoldBgColor,
//       builder: (context) {
//         return Container(
//           width: double.infinity,
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.of(context).pop();
//                     },
//                     child: Image.asset(
//                       IconsPath.cross,
//                       height: getHeight(24),
//                       width: getWidth(24),
//                     ),
//                   ),
//                   SizedBox(width: getWidth(16)),
//                   CustomText(
//                     text: "Report a mistake",
//                     color: AppColors.primaryTextColor,
//                     fontWeight: FontWeight.w400,
//                     fontSize: getWidth(16),
//                   ),
//                 ],
//               ),
//               SizedBox(height: getWidth(20)),
//               CustomTextfield(
//                 controller: controller.emailController,
//                 hintext: "Enter your email",
//                 title: "Email",
//               ),
//               SizedBox(height: getHeight(20)),
//               CustomTextfield(
//                 maxLines: 6,
//                 minLines: 3,
//                 radius: 10,
//                 controller: controller.descriptionController,
//                 hintext: "Description...",
//                 title: "Description",
//               ),
//               SizedBox(height: getWidth(20)),
//               CustomSubmitButton(text: "Submit", onTap: () {}),
//               SizedBox(height: getWidth(60)),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//
//   void showConfirmBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: AppColors.scaffoldBgColor,
//       builder: (context) {
//         return Container(
//           width: double.infinity,
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Image.asset(
//                 IconsPath.timer,
//                 height: getHeight(80),
//                 width: getWidth(120),
//               ),
//               SizedBox(height: getWidth(20)),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CustomText(
//                     text: "\"Salut\" ",
//                     fontWeight: FontWeight.bold,
//                     fontSize: getWidth(20),
//                     color: AppColors.primaryTextColor,
//                   ),
//                   CustomText(
//                     text: "means \"hi.\"",
//                     fontWeight: FontWeight.w400,
//                     fontSize: getWidth(20),
//                     color: AppColors.primaryTextColor,
//                   ),
//                 ],
//               ),
//               SizedBox(height: getHeight(8)),
//               Container(
//                 padding: EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   color: AppColors.chapterSelect,
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     CustomText(
//                       text: "What's been happening on your end?",
//                       color: AppColors.primaryTextColor,
//                       fontWeight: FontWeight.w500,
//                       fontSize: getWidth(16),
//                     ),
//                     SizedBox(height: getWidth(6)),
//                     CustomText(
//                       text: controller.selectedIndex.value == 0
//                           ? "True"
//                           : "False",
//                       color: AppColors.primaryTextColor,
//                       fontWeight: FontWeight.w400,
//                       fontSize: getWidth(14),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: getWidth(12)),
//               CustomText(
//                 text: "Salut is an informal French greeting that means hi.",
//                 color: AppColors.primaryTextColor,
//                 fontWeight: FontWeight.w400,
//                 fontSize: getWidth(14),
//               ),
//               SizedBox(height: getWidth(48)),
//             CustomSubmitButton(
//               text: "Continue",
//               onTap: () async {
//                 controller.videoPlayerController.pause();
//
//                 if (last == "last") {
//                   Get.toNamed(AppRoutes.checkPointScoreScreen)?.then((_) {
//                     Navigator.pop(context);
//
//                   });
//                 } else {
//                   Get.toNamed(AppRoutes.additionalScoreScreen)?.then((_) {
//                     Navigator.pop(context);
//
//                   });
//                 }
//               },
//             ),
//
//               SizedBox(height: getWidth(20)),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   void showExitDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) =>
//           AlertDialog(
//             backgroundColor: Colors.white,
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20)),
//             content: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   padding: EdgeInsets.only(left: 50, right: 50, top: 16),
//                   child: CustomText(
//                     textAlign: TextAlign.center,
//                     text: "Are you sure you want to quit the lesson?",
//                     fontSize: getWidth(16),
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.primaryTextColor,
//                   ),
//                 ),
//                 SizedBox(height: getHeight(4)),
//                 CustomText(
//                   textAlign: TextAlign.center,
//                   text: "Your progress won't be saved.",
//                   fontSize: getWidth(14),
//                   fontWeight: FontWeight.w400,
//                   color: AppColors.primaryTextColor,
//                 ),
//                 SizedBox(height: getHeight(16)),
//                 Container(
//                   height: 1.2,
//                   decoration: BoxDecoration(color: AppColors.bordarE0E0),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Get.delete<VideoPlayerController>();
//                     Get.toNamed(AppRoutes.navBarScreen);
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(vertical: 12),
//                     decoration: BoxDecoration(color: Colors.white),
//                     child: CustomText(
//                       textAlign: TextAlign.center,
//                       text: "Quit",
//                       fontSize: getWidth(16),
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.red,
//                     ),
//                   ),
//                 ),
//                 Container(
//                   height: 1,
//                   decoration: BoxDecoration(color: AppColors.bordarE0E0),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.of(context).pop();
//                   },
//                   child: Container(
//                     padding: EdgeInsets.only(top: 12, bottom: 12),
//                     decoration: BoxDecoration(color: Colors.white),
//                     child: CustomText(
//                       textAlign: TextAlign.center,
//                       text: "Continue learning",
//                       fontSize: getWidth(16),
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.primaryColor,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: getHeight(16)),
//               ],
//             ),
//           ),
//     );
//   }
// }