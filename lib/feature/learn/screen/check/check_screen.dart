// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:najwa_brighach/core/global_widget/custom_text.dart';
// import 'package:najwa_brighach/feature/learn/controller/learn_controller.dart';
//
// class CheckScreen extends StatelessWidget {
//   CheckScreen({super.key});
//
//   final LearnController controller = Get.put(LearnController());
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(title: CustomText(text: "Check Screen")),
//       body: Obx(() {
//         if (controller.isQuestion.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (controller.chapterData.isEmpty) {
//           return const Center(child: Text("No chapters found"));
//         }
//
//         return ListView.builder(
//           padding: const EdgeInsets.all(16),
//           itemCount: controller.chapterData.length,
//           itemBuilder: (context, chapterIndex) {
//             final chapter = controller.chapterData[chapterIndex];
//             final lessons = chapter["lessons"] ?? [];
//
//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "📘 ${chapter["title"]}",
//                   style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 ListView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: lessons.length,
//                   itemBuilder: (context, lessonIndex) {
//                     final lesson = lessons[lessonIndex];
//                     final questions = lesson["questions"] ?? [];
//
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 4),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           InkWell(
//                             onTap: () {
//                             //  Get.to(QuestionCheck(questions: questions));
//                             },
//                             child: Text(
//                               "   📖 ${lesson["title"]} ",
//                               style: const TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w500,
//                                 color: Colors.amber,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           // ListView.builder(
//                           //   shrinkWrap: true,
//                           //   physics: const NeverScrollableScrollPhysics(),
//                           //   itemCount: questions.length,
//                           //   itemBuilder: (context, qIndex) {
//                           //     final q = questions[qIndex];
//                           //     return Padding(
//                           //       padding: const EdgeInsets.symmetric(
//                           //         vertical: 2,
//                           //       ),
//                           //       child: Text(
//                           //         "      ❓ ${q["order"]}: ${q["title"]} (type: ${q["type"]})\n      👉 Answer: ${q["answer"]}",
//                           //         style: const TextStyle(fontSize: 14),
//                           //       ),
//                           //     );
//                           //   },
//                           // ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 16),
//               ],
//             );
//           },
//         );
//       }),
//     );
//   }
// }
