import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/api_urls.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/const/token_key.dart';
import '../../../core/helper/shared_preferences_helper.dart';
import '../../../core/route/route.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/validators/app_validators.dart';
import '../rg_onboarding/controller/second_onboarding_controller.dart';

class SignUpController extends GetxController {
  TextEditingController firstController = TextEditingController();
  TextEditingController lastController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  final prefs = SharedPreferencesHelper();

  final controller = Get.put(SelectRoleController());

  var isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  @override
  void onClose() {
    passController.dispose();
    super.onClose();
  }

  void validatePassword(String value) {
    final error = AppValidator.validatePassword(value);
    passwordError.value = error;
  }

  final passwordError = RxnString();

  Future<void> registration() async {
    Get.dialog(
      Center(child: SpinKitCircle(size: 70, color: AppColors.primaryColor)),
      barrierDismissible: false,
    );

    var url = ApiUrls.registerUrl;

    Map<String, dynamic> body = {
      'firstName': firstController.text,
      'lastName': lastController.text,
      'email': emailController.text,
      'userName': userNameController.text,
      'password': passController.text,
    };

    try {
      var response = await NetworkCaller().postRequest(body: body, url: url);

      if (response.isSuccess) {
        if (Get.isDialogOpen == true) Get.back();
        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize = 24.0
          ..backgroundColor = AppColors.green; //

        await EasyLoading.showSuccess(
          "تم التسجيل بنجاح",
          duration: const Duration(seconds: 1),
        );

        controller.isBeginnerOrFrench.value = false;

        final token = response.data["data"]["accessToken"];
        final name = response.data["data"]["firstName"];

        await prefs.setString(TokenKey.accessToken, token);

        await prefs.setString(TokenKey.name, name);

        Get.offAllNamed(
          AppRoutes.onboardingChoosingScreen,
          arguments: {"start": "star"},
        );
      } else {

        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize = 18.0 // ✅ increase font size
          ..backgroundColor = AppColors.red; //


        if (Get.isDialogOpen == true) Get.back();
        log("...................signUp..............${response.message}");
        //.
        if (response.message ==
            "Duplicate entity on the fields: users_userName_key") {
          EasyLoading.showError(
            ".اسم المستخدم مستخدم بالفعل",
            duration: const Duration(seconds: 1),
          );
        }
        if (response.message ==
            "Duplicate entity on the fields: users_email_key") {

          EasyLoading.showError(
            ".البريد الإلكتروني مستخدم بالفعل",
            duration: const Duration(seconds: 1),
          );

        }
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();
      Get.snackbar(
        "",
        ".م يتم التسجيل بنجاح، حاول مرة أخرى",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: AppColors.white,
      );
    } finally {
      if (Get.isDialogOpen == true) Get.back();
    }
  }
}
