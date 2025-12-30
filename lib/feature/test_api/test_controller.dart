import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:najwa_brighach/core/config/constants/auth_constants.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
import 'package:najwa_brighach/core/services/storage_services/storage_service.dart';

import 'chapter_response_model.dart';

class TestAppController extends GetxController {
  Rx<ChapterResponse> testAppModel = ChapterResponse().obs;

  Future<void> testApiCall() async {
    try {
      final response = await get(Uri.parse("http://172.252.13.78:5004/api/v1/users/chapters/for-user"), headers: {
        "Authorization": StorageService().getData(AuthConstants.accessToken) ?? ""
      },);

      if(response.statusCode == 200 || response.statusCode == 201){
        final jsonBody = jsonDecode(response.body);
        DebugServices().logInfo("Test App Body: $jsonBody");

        testAppModel.value = ChapterResponse.fromJson(jsonBody);

        DebugServices().logInfo("Test App Body parsing Model: ${testAppModel.value}");


      } else{
        DebugServices().logWarning("Test App Body: ${response.body}");

      }

    } catch (e) {
      DebugServices().logError("Test App Error: $e");
    }
  }
}
 