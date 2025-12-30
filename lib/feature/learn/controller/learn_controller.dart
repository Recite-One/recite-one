import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/api_urls.dart';
import 'package:najwa_brighach/core/services/network_caller.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/token_key.dart';
import '../../../core/helper/shared_preferences_helper.dart';
import '../../../core/route/route.dart';
import '../../../core/services/debug_ervices/debug_service.dart';
import '../../questions_flow/answer_controller.dart';
import '../../test_api/chapter_response_model.dart' hide Chapter;
import '../model/my_progress.dart';

class LearnController extends GetxController {
  RxBool isFront = true.obs;
  RxBool isLifeTimeBlock = false.obs;
  RxBool isBlock = false.obs;
  RxBool isNotification = false.obs;
  RxDouble questionTitleHeight = 0.0.obs;

  void onTapFlipCard() {
    isFront.value = !isFront.value;
  }

  var isShowSuggestions = false.obs;
  RxString myPoint = "".obs;
  RxString week = "".obs;
  RxString countDown = "".obs;
  // RxString week = "".obs;
  var myProgress = Rxn<ProgressResponse>();

  RxBool isOnTap = false.obs;

  void showSuggestions() {
    if (isShowSuggestions.value) return;

    isShowSuggestions.value = !isShowSuggestions.value;

    // isShowSuggestions.value = true;

    // Future.delayed(Duration(seconds: 3), () {
    //   isShowSuggestions.value = false;
    // });
  }

  RxString lessonIdBrother = "".obs;
  RxString restartLesson = "".obs;

  PageController pageController = PageController();
  RxInt currentPage = 0.obs;

  void nextPage(int totalQuestions) {
    if (currentPage.value < totalQuestions - 1) {
      currentPage.value++;
      pageController.animateToPage(
        currentPage.value,
        // duration: Duration(milliseconds: 500),
        duration: Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
    } else {
      DebugServices().logWarning("Reached the last question");
    }
  }

  final AnswerController answerController = Get.put(AnswerController());

  var selectedLevel = ''.obs;
  RxList<String> totalCount = ["", "", "", ""].obs;

  RxBool isCheck = false.obs;
  RxBool isCheckOnBording = false.obs;
  RxBool isLesson = false.obs;
  RxBool isLock = false.obs;

  List<String> levels = ['Easy', 'Medium', 'Hard'];

  void selectLevel(String value) {
    selectedLevel.value = value;
  }

  var selectedIndex = RxnInt(); // nullable int, no selection initially

  void selectIndex(int index) {
    if (selectedIndex.value == index) {
      selectedIndex.value = null; // toggle off if same tapped
    } else {
      selectedIndex.value = index;
    }
  }

  RxDouble progress = 0.00.obs;
  RxInt myScore = 0.obs;

  int get progressPercentage => (progress.value * 100).toInt();

  RxBool isQuestion1 = false.obs;
  final prefs = SharedPreferencesHelper();

  void getPercentage() async {
    try {
      isCheck.value = true;
      var response = await NetworkCaller().getRequest(ApiUrls.getPercentage);

      if (response.isSuccess) {
        final percentage = response.data["data"]["percentage"];

        double pr = (percentage is int)
            ? percentage.toDouble()
            : percentage as double;

        myPoint.value = response.data["data"]["totalStars"].toString();
        week.value = response.data["data"]["week"].toString();
        isBlock.value = response.data["data"]["isBlock"];
        countDown.value = response.data["data"]["countDown"];
        isLifeTimeBlock.value = response.data["data"]["isLifeTimeBlock"];
        isNotification.value = response.data["data"]["notifaction"];

        log(
          "..........respons...data.........${myProgress.value?.data?.isBlock}..................",
        );
        progress.value = pr;
        isCheck.value = false;

        setProgress(response.data["data"]["percentage"]);
        myProgress.value = ProgressResponse.fromJson(response.data);
      } else {
        isCheck.value = false;
        log(
          "..........respons...data.........${myProgress.value?.data?.isBlock}..................",
        );

        prefs.remove(TokenKey.accessToken);
        prefs.remove(TokenKey.login);

        Get.offAllNamed(AppRoutes.signInScreen);
      }
    } catch (e) {
      isCheck.value = false;
    } finally {
      isCheck.value = false;

      isQuestion.value = false;
    }
  }

  void setProgress(dynamic percentage) {
    double pr;

    if (percentage is int) {
      pr = percentage / 100;
    } else if (percentage is double) {
      pr = percentage / 100;
    } else {
      pr = 0.0;
    }

    progress.value = pr;
    log("Progress updated: ${progress.value}");
  }

  Future<void> unlockFirstChapter(String id) async {
    var body = {"lessonId": id, "unlock": true};

    try {
      Get.dialog(
        Center(child: SpinKitCircle(size: 70, color: AppColors.primaryColor)),
        barrierDismissible: false,
      );
      isCheck.value = true;

      var response = await NetworkCaller().postRequest(
        url: ApiUrls.chaptersComplete,
        body: body,
      );

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back();
        isLesson.value = true;
        isCheck.value = false;

        Get.offAllNamed(AppRoutes.navBarScreen);
      } else {
        if (Get.isDialogOpen == true) Get.back();

        isCheck.value = false;
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();

      isCheck.value = false;
    } finally {
      if (Get.isDialogOpen == true) Get.back();

      isCheck.value = false;

      isQuestion.value = false;
    }
  }

  Future<void> unlockFirstChapter3(String id) async {
    var body = {"lessonId": id, "unlock": true};

    try {
      Get.dialog(
        Center(child: SpinKitCircle(size: 70, color: AppColors.primaryColor)),
        barrierDismissible: false,
      );
      isCheck.value = true;

      var response = await NetworkCaller().postRequest(
        url: ApiUrls.chaptersComplete,
        body: body,
      );

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back();
        isCheck.value = false;

        Get.offAllNamed(AppRoutes.navBarScreen);
      } else {
        if (Get.isDialogOpen == true) Get.back();

        isCheck.value = false;
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();

      isCheck.value = false;
    } finally {
      if (Get.isDialogOpen == true) Get.back();

      isCheck.value = false;

      isQuestion.value = false;
    }
  }

  Future<bool> unlockFirstChapter1(String id, {Color? color}) async {
    var body = {"lessonId": id, "unlock": true};

    try {
      Get.dialog(
        Center(
          child: SpinKitCircle(
            size: 70,
            color: color ?? AppColors.primaryColor,
          ),
        ),
        barrierDismissible: false,
      );

      var response = await NetworkCaller().postRequest(
        url: ApiUrls.chaptersComplete,
        body: body,
      );

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back();

        isCheckOnBording.value = true;

        return true;
      } else {
        if (Get.isDialogOpen == true) Get.back();

        isCheckOnBording.value = false;
        return false;
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();

      isCheckOnBording.value = false;
      return false;
    } finally {
      if (Get.isDialogOpen == true) Get.back();
      isQuestion.value = false;
    }
  }

  var isPopupVisible = false.obs;
  var popupOffset = Offset.zero.obs;
  var popupWidth = 0.0.obs;

  void showPopupFor(GlobalKey key) {
    final renderBox = key.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;

    popupOffset.value = Offset(position.dx, position.dy + size.height + 8);
    popupWidth.value = size.width;
    isPopupVisible.value = true;

    Future.delayed(Duration(seconds: 3), () {
      isPopupVisible.value = false;
    });
  }

  RxBool isQuestion = false.obs;
  RxBool isBookmark = false.obs;
  String? fcmToken;

  fetchFCMToken() async {
    log("FCM Token:............................. $fcmToken");
  }

  Rx<ChapterResponse> testAppModel = ChapterResponse().obs;
  RxBool isLoading = true.obs;
  RxString errorMessage = ''.obs;

  Future<void> getAllChapter() async {
    testAppModel.value=ChapterResponse();
    isLoading.value = true;
    errorMessage.value = '';

    try {
      var url = ApiUrls.getChapters;
      var response = await NetworkCaller().getRequest(url);

      if (response.isSuccess) {
        // final jsonBody = jsonDecode(response.body);
        // DebugServices().logInfo("Test App Body: $jsonBody");


        testAppModel.value=ChapterResponse();
        testAppModel.value = ChapterResponse.fromJson(response.data);
        DebugServices().logInfo("Test App Body: ${testAppModel.value.data?[0].lessons?[0].questions?[0].isSaved}");
        isLoading.value = false; // success case
      } else {
        log(
          "......................LearnController.....g.....${response.data}........",
        );

        prefs.remove(TokenKey.accessToken);
        prefs.remove(TokenKey.login);

        Get.offAllNamed(AppRoutes.signInScreen);

        errorMessage.value =
            'Failed to fetch chapters. Status code: ${response.statusCode}';
        log(errorMessage.value);

        isLoading.value = false; // fail case
      }
    } catch (e) {
      errorMessage.value = 'Error in getAllChapter: $e';
      log(errorMessage.value);
      isLoading.value = false; // error case
    }
  }

  var bookmarkData = <Map<String, dynamic>>[].obs;

  var hasShownBottomSheet = false.obs;

  void resetBottomSheetFlag() {
    hasShownBottomSheet.value = false;
  }

  Future<void> getBookmarkList() async {
    if (isBookmark.value) return;
    isBookmark.value = true;

    try {
      isCheck.value = true;

      var response = await NetworkCaller().getRequest(ApiUrls.getBookmarkList);

      if (response.isSuccess) {
        final resData = response.data;
        log("Book mark $resData");

        if (resData["success"] == true) {
          final rawData = resData["data"] as List? ?? [];

          bookmarkData.assignAll(rawData.map((e) => e as Map<String, dynamic>));
        }
        isCheck.value = false;
      } else {
        log("......................LearnController........b..........");

        isCheck.value = false;
        prefs.remove(TokenKey.accessToken);
        prefs.remove(TokenKey.login);

        Get.offAllNamed(AppRoutes.signInScreen);
        log("Request failed: ${response.message}");
      }
    } catch (e) {
      isCheck.value = false;

      log("bookmark error: $e");
    } finally {
      isCheck.value = false;

      isBookmark.value = false;
    }
  }

  Map<String, RxBool> bookmarkStatus = {};


  RxBool isBookmarked(String questionId) {
    if (!bookmarkStatus.containsKey(questionId)) {
      bookmarkStatus[questionId] = false.obs;
    }
    return bookmarkStatus[questionId]!;
  }

  Future<void> addBookMark(String questionId) async {
    Map<String, String> body = {'questionId': questionId};

    var url = ApiUrls.addBookMark;

    try {
      var response = await NetworkCaller().postRequest(url: url, body: body);

      if (response.isSuccess) {
        isBookmarked(questionId).value = true;
        final message = response.message;
        log("message $message");
        log("add to bookmark $message");
        if (Get.isDialogOpen == true) Get.back();

        getBookmarkList();
      } else {
        log("......................LearnController.........a.........");

        prefs.remove(TokenKey.accessToken);
        prefs.remove(TokenKey.login);

        Get.offAllNamed(AppRoutes.signInScreen);
        final message = response.message;
        log("add to bookmark $message");
        EasyLoading.showError(
          message ?? "Error",
          duration: const Duration(seconds: 2),
        );
      }
    } catch (e) {
      log("add to bookmark $e");
    }
  }

  Map<String, RxBool> flipStates = {};

  RxBool getFlipState(String questionId) {
    if (!flipStates.containsKey(questionId)) {
      flipStates[questionId] = true.obs; // start showing front
    }
    return flipStates[questionId]!;
  }

  @override
  void onInit() {
    getAllChapter();
    getBookmarkList();
    getPercentage();
    super.onInit();
  }
}
