import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class DummyReviewScreen extends StatelessWidget {
  const DummyReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dummy Review")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView.separated(
          itemBuilder: (context, index) {
            return Card(child: Text("$index data"));
          },
          separatorBuilder: (_, __) => Gap(16),
          itemCount: 16,
        ),
      ),
    );
  }
}
