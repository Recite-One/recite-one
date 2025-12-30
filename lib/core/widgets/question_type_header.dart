import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class QuestionTypeHeader extends StatelessWidget {
  const QuestionTypeHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width / 17,
              fontWeight: FontWeight.w900,
            ),
          ),
          Gap(16),
        ],
      ),
    );
  }
}