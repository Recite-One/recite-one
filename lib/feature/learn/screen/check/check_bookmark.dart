// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';

import '../../controller/learn_controller.dart';

class CheckBookmarkList extends StatelessWidget {
  CheckBookmarkList({super.key});
  final LearnController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bookmarklist")),
      body: Obx(() {
        if (controller.isBookmark.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.bookmarkData.isEmpty) {
          return const Center(child: Text("No bookmark found"));
        }
        final bookmark = controller.bookmarkData.reversed.toList();
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: bookmark.length,
          itemBuilder: (context, index) {
            final data = bookmark[index];

            return ListTile(
              onTap: () {
                controller.addBookMark(data["question"]["id"]);
                print(data["question"]["id"]);
              },
              title: CustomText(text: data["question"]["title"]),
            );
          },
        );
      }),
    );
  }
}
