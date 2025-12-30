import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/feature/test_api/test_controller.dart';

class TestApiScren extends StatelessWidget {
  TestApiScren({super.key});

  final TestAppController testController = Get.put(TestAppController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Test API")),
      body: Center(child: ElevatedButton(
        onPressed: () async {
          await testController.testApiCall();
        },
        child: Text("Hit API"),
      ),),
    );
  }

}