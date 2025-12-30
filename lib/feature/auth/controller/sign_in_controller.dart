import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/api_urls.dart';
import 'package:najwa_brighach/core/const/token_key.dart';
import 'package:najwa_brighach/core/route/route.dart';
import 'package:najwa_brighach/feature/auth/screen/sign_in_screen.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/helper/shared_preferences_helper.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/validators/app_validators.dart';
import '../model/user_model .dart';

class SignInController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  /// text: "parvej@gmail.com"
  /// ///text: "123456"
  var isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  final prefs = SharedPreferencesHelper();

  String? fcmToken;
  RxBool isLoading = false.obs;
  void validatePassword(String value) {
    final error = AppValidator.validatePassword(value);
    passwordError.value = error;
  }

  final passwordError = RxnString();

  Future<void> loginIn() async {
    if (isLoading.value) return;
    isLoading.value = true;

    await fetchFCMToken();

    Get.dialog(
      Center(child: SpinKitCircle(size: 70, color: AppColors.primaryColor)),
      barrierDismissible: false,
    );

    String? token = await FirebaseMessaging.instance.getToken();

    log(".....login........token.$token");

    Map<String, dynamic> body = {
      'emailOrUserName': emailController.text,
      'password': passController.text,
      'fcmToken': token??"" ,
    };

    var url = ApiUrls.loginUrl;

    try {
      var response = await NetworkCaller().postRequest(body: body, url: url);

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back();

        final loginResponse = LoginResponse.fromJson(response.data);

        await prefs.setString(TokenKey.name, loginResponse.data.name);

        log(
          ".........erere.......fgdfdfdfdfd.     ${loginResponse.data.name}............}",
        );

        if (loginResponse.data.dailyGoal) {
          prefs.remove(TokenKey.accessToken);

          await prefs.setString(
            TokenKey.accessToken,
            loginResponse.data.accessToken,
          );

          await prefs.setString(TokenKey.login, "login");

          await prefs.setString(TokenKey.userId, loginResponse.data.id);
        await  setStartTime();
          clearTextFields();
          log("...................${prefs.getString(TokenKey.accessToken)}");

          Get.offAllNamed(AppRoutes.navBarScreen);
        } else {
          prefs.remove(TokenKey.accessToken);
          if (Get.isDialogOpen == true) Get.back();

          await prefs.setString(
            TokenKey.accessToken,
            loginResponse.data.accessToken,
          );
          clearTextFields();
          Get.toNamed(AppRoutes.onboardingChoosingScreen);
        }
      } else {
        if (Get.isDialogOpen == true) Get.back();

        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize = 24.0
          ..backgroundColor = AppColors.red;
        EasyLoading.showError(
          "لم يتم العثور على المستخدم",
          duration: const Duration(seconds: 1),
        );
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();

      log("..................${e.toString()}");
      if (Get.isDialogOpen == true) Get.back();
    } finally {
      if (Get.isDialogOpen == true) Get.back();
      isLoading.value = false;
    }
  }

  fetchFCMToken() async {
    log("FCM Token:............................. $fcmToken");
  }

  Future<void> setStartTime() async {
    String currentTime = DateTime.now().toUtc().toIso8601String();

    Map<String, dynamic> body = {"readStart": currentTime};

    var url = ApiUrls.updateProfile;

    try {
      var response = await NetworkCaller().putRequest(body: body, url: url);

      if (response.isSuccess) {
        log(".....ff..rrr...time....${response.data}....}");
      } else {
        Get.to(SignInScreen());

        log("..........time....${response.message}....}");
      }
    } catch (e) {
      log("..................${e.toString()}");
      if (Get.isDialogOpen == true) Get.back();
    } finally {
      if (Get.isDialogOpen == true) Get.back();
    }
  }
  Future<void> setEnd() async {
    String currentTime = DateTime.now().toUtc().toIso8601String();

    Map<String, dynamic> body = {"readEnd": currentTime};

    var url = ApiUrls.updateProfile;

    try {
      var response = await NetworkCaller().putRequest(body: body, url: url);

      if (response.isSuccess) {
        log(".....ff..rrr...time....${response.data}....}");
      } else {
        Get.to(SignInScreen());

        log("..........time....${response.message}....}");
      }
    } catch (e) {
      log("..................${e.toString()}");
      if (Get.isDialogOpen == true) Get.back();
    } finally {
      if (Get.isDialogOpen == true) Get.back();
    }
  }



  void clearTextFields() {
    emailController.clear();
    passController.clear();
  }



}
