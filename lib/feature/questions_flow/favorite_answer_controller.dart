// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:gap/gap.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart';
// import 'package:najwa_brighach/core/config/constants/api_endpoints.dart';
// import 'package:najwa_brighach/core/config/constants/auth_constants.dart';
// import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
// import 'package:najwa_brighach/core/services/storage_services/storage_service.dart';
// import '../../../core/const/app_colors.dart';
// import '../../../core/const/image_path.dart';
// import '../../../core/global_widget/custom_submit_button.dart';
// import '../learn/controller/learn_controller.dart';
// import '../profile/setting/controller/favorite_questions_controller.dart';
// import '../test_api/chapter_response_model.dart';
//
// class FavoriteAnswerController extends GetxController {
//
//
//   Future<void> favoriteAnswerController({
//     required String questionId,
//     required dynamic userAnswer,
//     required BuildContext context,
//     required Question q,
//     required int totalQuestions,
//     required List<dynamic> questions,
//   }) async {
//     EasyLoading.show(status: "Loading...");
//     try {
//       final inputData = {
//         "questionId": questionId,
//         "userAnswer": userAnswer,
//       };
//
//       final Uri url = Uri.parse(ApiEndpoints.answerEndpoint);
//
//       DebugServices().logInfo("User Answer (raw): $userAnswer");
//
//       final response = await post(
//         url,
//         body: jsonEncode(inputData),
//         headers: {
//           "Authorization": StorageService().getData(AuthConstants.accessToken) ?? "",
//           "Content-Type": "application/json",
//         },
//       );
//
//       DebugServices().logInfo(
//         "Access Token: ${StorageService().getData(AuthConstants.accessToken) ?? ""}",
//       );
//
//       if (response.statusCode == 200) {
//         final body = jsonDecode(response.body);
//
//         if (body['data'] != null) {
//           dynamic correctAnswer = body['data']['correctAnswer'];
//           bool isCorrect = body['data']['isCorrect'] ?? false;
//
//           if (correctAnswer is String) {
//             try {
//               final parsed = jsonDecode(correctAnswer);
//               if (parsed is List || parsed is Map) {
//                 correctAnswer = parsed;
//               }
//             } catch (e) {
//               DebugServices().logWarning("Failed to parse correctAnswer: $e");
//             }
//
//           }
//
//           /// kasdfhkasf askfh
//           if (context.mounted) {
//             answerPopUp(
//               context: context,
//               q: q,
//               answer: correctAnswer ?? 'No answer available',
//               isCorrect: isCorrect,
//               userAnswer: userAnswer,
//               onContinue: () async {
//
//                 if (questionId == questions[questions.length - 1].id) {
//                 Get.find<LearnController>().lessonIdBrother.value = "";
//
//                   Get.back();
//                   Get.back();
//
//
//                 } else{
//                   final LearnController learnController = Get.find<LearnController>();
//                   Navigator.pop(context);
//                   learnController.nextPage(totalQuestions);
//                 }
//
//               },
//             );
//           }
//           DebugServices().logInfo("Answer Response Body: ${response.body}");
//         } else {
//           if (context.mounted) {
//             _showErrorPopup(context, "No data received from server");
//           }
//           DebugServices().logWarning("No data in response: ${response.body}");
//         }
//
//         Get.find<FavoriteQuestionsController>().getSaveQuestion();
//
//       } else {
//         EasyLoading.showError("${jsonDecode(response.body)['message']}");
//         DebugServices().logWarning(
//           "Answer Response Status: ${response.statusCode}, Body: ${response.body}",
//         );
//       }
//     } catch (e) {
//       DebugServices().logError("Answer Exception: $e");
//       if (context.mounted) {
//         _showErrorPopup(context, "Error: ${e.toString()}");
//       }
//     } finally {
//       EasyLoading.dismiss();
//     }
//   }
//
//   void _showErrorPopup(BuildContext context, String message) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text("Error"),
//         content: Text(message),
//         actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text("OK"))],
//       ),
//     );
//   }
//
// }
//
// Future<dynamic> answerPopUp({
//   required BuildContext context,
//   required Question q,
//   required dynamic answer,
//   required bool isCorrect,
//   required dynamic userAnswer,
//   required VoidCallback onContinue,
// }) {
//   String formatAnswer(dynamic answer) {
//     if (answer is String) {
//       return answer;
//     } else if (answer is List) {
//       return answer
//           .map((item) {
//         if (item is Map) {
//           return '{${item.entries.map((e) => '${e.key}: ${e.value}').join(', ')}}';
//         }
//         return item.toString();
//       })
//           .join(', ');
//     } else if (answer is Map) {
//       return answer.entries.map((e) => '${e.key}: ${e.value}').join(', ');
//     }
//     return answer.toString();
//   }
//
//   return showModalBottomSheet(
//     isScrollControlled: true,
//     isDismissible: false,
//     enableDrag: false,
//     context: context,
//     builder: (context) {
//
//       return Container(
//         width: double.maxFinite,
//         decoration: BoxDecoration(
//           color: AppColors.white,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(16),
//             topRight: Radius.circular(16),
//           ),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Stack(
//                   children: [
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Align(
//                           alignment: Alignment.center,
//                           child: Image.asset(
//                             isCorrect == true
//                                 ? ImagePath.rightAnswerMeter
//                                 : ImagePath.wrongAnswerMeter,
//                             height: 80,
//                             width: 120,
//                           ),
//                         ),
//                         Gap(16),
//                         Text(q.title ?? "", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
//                         Gap(16),
//                         Container(
//                           width: double.maxFinite,
//                           padding: EdgeInsets.all(16),
//                           decoration: BoxDecoration(
//                             color: Color(0xFFF2F7FD),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Text(
//                             formatAnswer(answer),
//                             style: TextStyle(
//                               fontWeight: FontWeight.w500,
//                               fontSize: 16,
//                               color: isCorrect ? Colors.green : Colors.red,
//                             ),
//                           ),
//                         ),
//                         Gap(16),
//                         Container(
//                           width: double.maxFinite,
//                           padding: EdgeInsets.all(16),
//                           decoration: BoxDecoration(
//                             color: Color(0xFFF2F7FD),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child:   Text(
//                             textDirection: TextDirection.rtl,
//                             q.suggestion ?? "",
//                             style: TextStyle(
//                               fontWeight: FontWeight.w500,
//                               fontSize: 16,
//                             ),
//                           ),
//                         ),
//                         Gap(24),
//                         CustomSubmitButton(
//                           text: "تابع",
//                           onTap: () {
//                             onContinue();
//                           },
//                         ),
//                       ],
//                     ),
//
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );
//     },
//   );
// }

import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:najwa_brighach/core/config/constants/api_endpoints.dart';
import 'package:najwa_brighach/core/config/constants/auth_constants.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
import 'package:najwa_brighach/core/services/storage_services/storage_service.dart';
import 'package:video_player/video_player.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/const/image_path.dart';
import '../../../core/global_widget/custom_submit_button.dart';
import '../learn/controller/question_controller.dart';
import '../test_api/chapter_response_model.dart';
import 'audio_player_controller.dart';

class FavoriteAnswerController extends GetxController {
  Future<void> favoriteAnswerController({
    required String lessonId,
    required String questionId,
    required dynamic userAnswer,
    required BuildContext context,
    required Question q,
    required int totalQuestions,
    required List<dynamic> questions,
    String? isCheckpoint,
    final String? isFinalCheckpoint,
    String? questionType,
  }) async {
    try {
      if (q.type != "FLIPCARD" && q.type != "PUT_IN_ORDER") {

        await Future.delayed(Duration(milliseconds: 700), () {
          if (context.mounted) {
            answerPopUp(
              context: context,
              q: q,
              answer: q.answer ?? 'No answer available',
              isCorrect: q.answer == userAnswer,
              userAnswer: userAnswer,
              onContinue: () async {
                Get.back();
                Get.back();

                final lastQuestionId = questions.last.id.toString();
                final currentQuestionId = questionId.toString();

                DebugServices().logInfo(
                  "CurrentQID: $currentQuestionId | LastQID: $lastQuestionId",
                );

                // if (currentQuestionId == lastQuestionId) {
                //   DebugServices().logInfo("Last question reached. Calling CompleteLesson API...");
                //   Get.find<LearnController>().lessonIdBrother.value = "";
                //
                //   await Get.find<CompleteLessonController>().completeLesson(
                //     lessonId: lessonId,
                //     isCheckpoint: isCheckpoint,
                //     isFinalCheckpoint: isFinalCheckpoint,
                //   );
                // } else {
                //   DebugServices().logInfo("Moving to next question...");
                //   final learnController = Get.find<LearnController>();
                //   learnController.nextPage(totalQuestions);
                // }
              },
            );
          }
        });
      }

      if(q.type == "FLIPCARD" || q.type == "PUT_IN_ORDER" ){
        Get.back();
      }

      final inputData = {"questionId": questionId, "userAnswer": userAnswer};

      final Uri url = Uri.parse(ApiEndpoints.answerEndpoint);

      DebugServices().logInfo("User Answer (raw): $userAnswer");

      final response = await post(
        url,
        body: jsonEncode(inputData),
        headers: {
          "Authorization": StorageService().getData(AuthConstants.accessToken) ?? "",
          "Content-Type": "application/json",
        },
      );

      DebugServices().logInfo(
        "Access Token: ${StorageService().getData(AuthConstants.accessToken) ?? ""}",
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);

        if (questionType != null && questionType == "FLIPCARD") {
          return;
        }

        if (body['data'] != null) {
          dynamic correctAnswer = body['data']['correctAnswer'];
          bool isCorrect = body['data']['isCorrect'] ?? false;

          DebugServices().logInfo("Body Data: $body");

          if (correctAnswer is String) {
            try {
              final parsed = jsonDecode(correctAnswer);
              if (parsed is List || parsed is Map) {
                correctAnswer = parsed;
              }
            } catch (e) {
              DebugServices().logWarning("Failed to parse correctAnswer: $e");
            }
          }

          // if (context.mounted) {
          //   answerPopUp(
          //     context: context,
          //     q: q,
          //     answer: correctAnswer ?? 'No answer available',
          //     isCorrect: isCorrect,
          //     userAnswer: userAnswer,
          //     onContinue: () async {
          //       Navigator.pop(context);
          //
          //       final lastQuestionId = questions.last.id.toString();
          //       final currentQuestionId = questionId.toString();
          //
          //       DebugServices().logInfo(
          //         "CurrentQID: $currentQuestionId | LastQID: $lastQuestionId",
          //       );
          //
          //       if (currentQuestionId == lastQuestionId) {
          //         DebugServices().logInfo("Last question reached. Calling CompleteLesson API...");
          //         Get.find<LearnController>().lessonIdBrother.value = "";
          //
          //         await Get.find<CompleteLessonController>().completeLesson(
          //           lessonId: lessonId,
          //           isCheckpoint: isCheckpoint,
          //           isFinalCheckpoint: isFinalCheckpoint,
          //         );
          //       } else {
          //         DebugServices().logInfo("Moving to next question...");
          //         final learnController = Get.find<LearnController>();
          //         learnController.nextPage(totalQuestions);
          //       }
          //     },
          //   );
          // }
          DebugServices().logInfo("Answer Response Body: ${response.body}");


        } else {
          if (context.mounted) {
            _showErrorPopup(context, "No data received from server");
          }
          DebugServices().logWarning("No data in response: ${response.body}");
        }
      } else {
        //   EasyLoading.showError("${jsonDecode(response.body)['message']}");
        DebugServices().logWarning(
          "Answer Response Status: ${response.statusCode}, Body: ${response.body}",
        );
      }
    } catch (e) {
      DebugServices().logError("Answer Exception: $e");
      if (context.mounted) {
        _showErrorPopup(context, "Error: ${e.toString()}");
      }
    } finally {
      EasyLoading.dismiss();
    }
  }

  void _showErrorPopup(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Error"),
        content: Text(message),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text("OK"))],
      ),
    );
  }
}




Future<dynamic> answerPopUp({
  required BuildContext context,
  required Question q,
  required dynamic answer,
  required bool isCorrect,
  required dynamic userAnswer,
  required VoidCallback onContinue,
}) {
  String formatAnswer(dynamic answer) {
    final audioController = Get.find<AudioPlayerController>();
    audioController.audioPlayer.stop();
    audioController.isPlaying.value = false;

    final videoQuestionPlayer = Get.put(VideoQuestionPlayer( videoUrl: ''));
    videoQuestionPlayer.pause();

    log("audio.................................");

    if (answer is String) {
      return answer;
    } else if (answer is List) {
      return answer
          .map((item) {
        if (item is Map) {
          return '{${item.entries.map((e) => '${e.key}: ${e.value}').join(', ')}}';
        }
        return item.toString();
      })
          .join(', ');
    } else if (answer is Map) {
      return answer.entries.map((e) => '${e.key}: ${e.value}').join(', ');
    }
    return answer.toString();
  }

  List<String> wrongAnswerGreetings = ["واصل المحاولة!", "حاول مجددًا!", "اقتربت كثيرًا!"];
  List<String> correctAnswerGreetings = ["ما شاء الله!", "تَقَدُّم مَلموس!", "أحسنت!"];

  final random = DateTime.now().millisecondsSinceEpoch;
  String greeting = isCorrect
      ? correctAnswerGreetings[random % correctAnswerGreetings.length]
      : wrongAnswerGreetings[random % wrongAnswerGreetings.length];

  return showModalBottomSheet(
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: false,
    context: context,
    builder: (context) {
      return Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Image.asset(
                              isCorrect ? ImagePath.rightAnswerMeter : ImagePath.wrongAnswerMeter,
                              height: MediaQuery.sizeOf(context).width / 3.5,
                              width: MediaQuery.sizeOf(context).width / 3.5,
                            ),
                          ),

                          Align(
                            alignment: AlignmentGeometry.center,
                            child: Text(
                              textDirection: TextDirection.rtl,
                              greeting,
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: MediaQuery.sizeOf(context).width / 18,
                                color: Colors.black,
                              ),
                            ),
                          ),

                          Gap(16),
                          Text(
                            textDirection: TextDirection.rtl,
                            q.explanation == null || q.explanation?.isEmpty == true
                                ? ""
                                : q.explanation!,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: MediaQuery.sizeOf(context).width / 18,
                              color: Colors.black,
                            ),
                          ),
                          Gap(24),
                          CustomSubmitButton(text: "تابع", onTap: onContinue),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
