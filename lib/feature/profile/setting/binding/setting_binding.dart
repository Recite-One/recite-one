import 'package:get/get.dart';
import 'package:najwa_brighach/feature/profile/setting/controller/favorite_questions_controller.dart';
class SettingBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<FavoriteQuestionsController>(() => FavoriteQuestionsController());
  }



}