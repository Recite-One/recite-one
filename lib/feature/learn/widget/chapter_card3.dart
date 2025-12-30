// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../core/const/app_colors.dart';
// import '../../../core/const/app_sizes.dart';
// import '../../../core/const/icons_path.dart';
// import '../../../core/global_widget/custom_text.dart';
// import '../controller/learn_controller.dart';

// class ChapterCard3 extends StatelessWidget {
//   final controller = Get.put(LearnController());
//   final String title;
//   final int chapterIndex;
//   final int lessonIndex;
//   final String tagText;
//   final String tagIconPath;
//   final String imagePath;
//   final String lockIconPath;
//   final VoidCallback? onTap;
//
//   ChapterCard3({
//     super.key,
//     required this.title,
//     required this.tagText,
//     required this.tagIconPath,
//     required this.imagePath,
//     required this.lockIconPath,
//     this.onTap,
//     required this.chapterIndex,
//     required this.lessonIndex,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(
//         vertical: getHeight(0),
//         horizontal: getWidth(0),
//       ),
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           Container(
//             alignment: Alignment.center,
//             child: GestureDetector(
//               onTap: onTap,
//               child: Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(1),
//                   gradient: RadialGradient(
//                     center: Alignment(-0.8, -0.5), // Towards top-left
//                     radius: 1.0,
//                     colors: [
//                       Color(0xFFDED8F7),
//                       Color(0xFFEDEAFA),
//                       AppColors.scaffoldBgColor,
//                     ],
//                     stops: [0.0, 0.7, 1.0],
//                   ),
//                 ),
//                 child: Container(
//                   padding: EdgeInsets.all(getWidth(14)),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           Container(
//                             padding: EdgeInsets.symmetric(
//                               horizontal: 8,
//                               vertical: 4,
//                             ),
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(24),
//                               color: AppColors.purple,
//                             ),
//                             child: Row(
//                               children: [
//                                 Image.asset(tagIconPath),
//                                 SizedBox(width: getWidth(4)),
//                                 CustomText(
//                                   text: tagText,
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: getWidth(12),
//                                   color: AppColors.white,
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(height: getHeight(12)),
//                           CustomText(
//                             text: title,
//                             fontWeight: FontWeight.w500,
//                             fontSize: getWidth(14),
//                             color: AppColors.primaryTextColor,
//                           ),
//                         ],
//                       ),
//                       SizedBox(width: getWidth(16)),
//                       Stack(
//                         alignment: Alignment.center,
//                         children: [
//                           Container(
//                             margin: EdgeInsets.all(6),
//
//                             height: getWidth(72),
//                             width: getWidth(72),
//                             padding: EdgeInsets.all(3),
//                             decoration: BoxDecoration(
//                               color: AppColors.white,
//                               borderRadius: BorderRadius.circular(50),
//                               border: Border.all(
//                                 color:
//                                     controller
//                                             .nestedList[chapterIndex][lessonIndex] ==
//                                         false
//                                     ? AppColors.chapterBordar
//                                     : AppColors.indicator,
//                                 width: 4,
//                               ),
//                             ),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(50),
//                               child: Image.asset(imagePath, fit: BoxFit.cover),
//                             ),
//                           ),
//
//                           (chapterIndex == 0 && lessonIndex == 0)
//                               ? SizedBox() // First item ever, don't show lock
//                               : (lessonIndex == 0
//                                     // First lesson in current chapter → check last lesson of previous chapter
//                                     ? (controller
//                                                   .nestedList[chapterIndex - 1]
//                                                   .last ==
//                                               true
//                                           ? SizedBox()
//                                           : Image.asset(
//                                               lockIconPath,
//                                               height: getHeight(30),
//                                               width: getWidth(23),
//                                             ))
//                                     : (controller.nestedList[chapterIndex][lessonIndex -
//                                                   1] ==
//                                               true
//                                           ? SizedBox()
//                                           : Image.asset(
//                                               lockIconPath,
//                                               height: getHeight(30),
//                                               width: getWidth(23),
//                                             ))),
//                           Positioned(
//                             bottom: 0,
//                             child:
//                                 controller
//                                         .nestedList[chapterIndex][lessonIndex] ==
//                                     false
//                                 ? SizedBox()
//                                 : Image.asset(
//                                     IconsPath.check,
//                                     height: getHeight(16),
//                                     width: getWidth(16),
//                                   ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
