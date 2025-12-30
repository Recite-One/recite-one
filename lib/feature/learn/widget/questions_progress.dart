import 'package:flutter/material.dart';
import 'package:linear_progress_bar/linear_progress_bar.dart';

class QuestionsProgress extends StatelessWidget {
  const QuestionsProgress({
    super.key,
    required this.maxStep,
    required this.currentStep,
  });

  final int maxStep;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 10,
      width: double.maxFinite,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: LinearProgressBar(
          maxSteps: maxStep,
          progressType: LinearProgressBar.progressTypeLinear,
          currentStep: currentStep,
          progressColor: Colors.green,
          backgroundColor: Colors.grey.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
