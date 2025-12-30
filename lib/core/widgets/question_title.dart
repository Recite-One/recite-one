import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
import 'package:najwa_brighach/feature/learn/controller/learn_controller.dart';

class QuestionTitle extends StatefulWidget {
  const QuestionTitle({super.key, required this.title});

  final String? title;

  @override
  State<QuestionTitle> createState() => _QuestionTitleState();
}

class _QuestionTitleState extends State<QuestionTitle> {
  final GlobalKey _boxKey = GlobalKey();
  final RxDouble boxHeight = 0.0.obs;

  void _calculateHeight() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final RenderBox? box =
      _boxKey.currentContext?.findRenderObject() as RenderBox?;
      if (box != null) {
        boxHeight.value = box.size.height;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    _calculateHeight();

    ever(boxHeight, (h) {
      DebugServices().logInfo("QuestionTitle height: $h");
      Get.find<LearnController>().questionTitleHeight.value = h;
    });

    return SizedBox(
      key: _boxKey,
      child: Column(
        children: [
          Text(
            widget.title ?? "",
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width / 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Gap(16),
        ],
      ),
    );
  }
}
