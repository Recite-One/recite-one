import 'package:get/get.dart';
import 'package:najwa_brighach/feature/learn/controller/learn_controller.dart';
import 'package:najwa_brighach/feature/profile/controller/profile_controller.dart';
import 'package:najwa_brighach/feature/review/controller/review_controller.dart';

import '../../profile/setting/controller/favorite_questions_controller.dart';
import '../additional_screen/controller/start_steak_controller.dart';

class LearnBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LearnController>(() => LearnController());
    Get.lazyPut<StartSteakController>(() => StartSteakController());
    Get.lazyPut<ProfileController>(() => ProfileController());
    Get.lazyPut<ReviewController>(() => ReviewController());
    Get.lazyPut<FavoriteQuestionsController>(
      () => FavoriteQuestionsController(),
    );
  }
}

///
