import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ControllerDD extends GetxController {
  var myValue = 0.obs; // reactive variable
  Timer? timer;
  int timeInSeconds = 20; // example timer duration

  @override
  void onInit() {
    super.onInit();

    ever(myValue, (value) {
      if (value > 10) {
        // your condition
        log("Condition met! Navigating...");
        Get.to(AnotherScreen());
      }
    });

    startTimer();
  }

  void startTimer() {
    int remaining = timeInSeconds;
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      remaining--;
      log("Timer: $remaining seconds left");

      if (remaining <= 0) {
        timer?.cancel();
        log("Time finished! Logging something...");
      }
    });
  }

  // Can update from anywhere
  void updateValue(int newValue) {
    myValue.value = newValue;
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}

// Example of another screen
class AnotherScreen extends StatelessWidget {
  const AnotherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Another Screen")),
      body: Center(child: Text("Navigated because condition met!")),
    );
  }
}
