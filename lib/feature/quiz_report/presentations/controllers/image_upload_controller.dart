import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:najwa_brighach/core/config/constants/api_endpoints.dart';

import '../../../../core/config/constants/auth_constants.dart';
import '../../../../core/const/app_colors.dart';
import '../../../../core/services/debug_ervices/debug_service.dart';
import '../../../../core/services/storage_services/storage_service.dart';

class ImageUploadController  extends GetxController {
  final ImagePicker _picker = ImagePicker();
  Rx<File?> selectedImage = Rx<File?>(null);

  RxString imageUrl = "".obs;

  Future<void> pickImage(ImageSource source) async {
    try {
      final pickedFile = await _picker.pickImage(source: source, imageQuality: 85);

      if (pickedFile != null) {
        final extension = pickedFile.path.split('.').last.toLowerCase();
        DebugServices().logInfo("Picked file extension: .$extension");

        if (!['jpg', 'jpeg', 'png'].contains(extension)) {
          EasyLoading.showError("Unsupported image type: .$extension");
          DebugServices().logError("Unsupported extension: .$extension");
          return;
        }

        selectedImage.value = File(pickedFile.path);
        DebugServices().logInfo("Picked image path: ${pickedFile.path}");


        await uploadImage();
      } else {
        DebugServices().logWarning("Image picking cancelled.");
      }
    } catch (e) {
      DebugServices().logError("Error picking image: $e");
      EasyLoading.showError("Failed to pick image");
    }
  }

  Future<void> uploadImage() async {
    if (selectedImage.value == null) {
      EasyLoading.showError("No image selected");
      DebugServices().logWarning("No image selected for upload.");
      return;
    }


    EasyLoading.instance
      ..loadingStyle = EasyLoadingStyle.custom
      ..indicatorColor = AppColors.white
      ..maskType = EasyLoadingMaskType.none
      ..toastPosition = EasyLoadingToastPosition.bottom
      ..textColor = AppColors.white
      ..fontSize =
      24.0 // ✅ increase font size
      ..backgroundColor = AppColors.green;
    EasyLoading.show(status: "...جاري التحميل");

    final uri = Uri.parse(ApiEndpoints.uploadEndpoint);

    try {
      final file = selectedImage.value!;
      final filePath = file.path;
      final mimeType = lookupMimeType(filePath) ?? 'image/jpeg';

      DebugServices().logInfo("Uploading to: $uri");
      DebugServices().logInfo("File Path: $filePath");
      DebugServices().logInfo("MIME Type: $mimeType");

      final multipartFile = http.MultipartFile(
        'upload',
        file.readAsBytes().asStream(),
        file.lengthSync(),
        filename: file.path.split('/').last,
        contentType: MediaType.parse(mimeType),
      );

      final request = http.MultipartRequest('POST', uri)
        ..files.add(multipartFile)
        ..headers.addAll({
          'Content-Type': 'multipart/form-data',
          'Authorization': StorageService().getData(AuthConstants.accessToken) ?? "",
        });
      final streamedResponse = await request.send();
      final responseBody = await streamedResponse.stream.bytesToString();

      DebugServices().logInfo("Status Code: ${streamedResponse.statusCode}");
      DebugServices().logInfo("Response Body: $responseBody");

      if (streamedResponse.statusCode == 200) {
        EasyLoading.instance
          ..loadingStyle = EasyLoadingStyle.custom
          ..indicatorColor = Colors.white
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textColor = Colors.white
          ..fontSize = 24.0 // ✅ increase font size
          ..backgroundColor = AppColors.green; //
        EasyLoading.showSuccess("تم تحميل الصورة بنجاح");

        try {
          final json = jsonDecode(responseBody);
          DebugServices().logInfo("Decoded JSON: $json");
          imageUrl.value = jsonDecode(responseBody)['url'];
        } catch (e) {
          DebugServices().logWarning("Response not JSON: $e");
        }
      } else {
        EasyLoading.showError("Upload failed");
        DebugServices().logError("Upload failed with status ${streamedResponse.statusCode}");
        DebugServices().logError("Response Body: $responseBody");
      }
    } catch (e) {
      DebugServices().logError("Upload exception: $e");
    } finally {
      EasyLoading.dismiss();
    }
  }
}
