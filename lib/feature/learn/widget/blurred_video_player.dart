import 'dart:developer';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/token_key.dart';
import 'package:najwa_brighach/core/widgets/square_shimmer_box.dart';
import 'package:video_player/video_player.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/helper/shared_preferences_helper.dart';
import '../controller/question_controller.dart';

class BlurredVideoPlayer extends StatelessWidget {

  BlurredVideoPlayer({
    super.key,
    required this.videoUrl,
    required this.questionId,
  });

  final String videoUrl;
  final String questionId;
  final prefs = SharedPreferencesHelper();
  @override
  Widget build(BuildContext context) {
log("................video..........$videoUrl");
    final VideoQuestionPlayer controller = Get.put(
      VideoQuestionPlayer(videoUrl: videoUrl),
      tag: questionId,
    );


    prefs.setString(TokenKey.qId,questionId);
    return Obx(() {
      if (!controller.isInitialized.value) {
        return AspectRatio(
          aspectRatio: 16/9,
          child: SquareShimmerBox(),
        );
      }

      return AspectRatio(
        aspectRatio: 16 / 9,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              VideoPlayer(controller.videoPlayerController),
              Positioned(
                bottom: 12,
                left: 24,
                right: 24,
                child: SizedBox(
                  height: getHeight(32),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        padding: EdgeInsets.zero,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Obx(() => SizedBox(
                              height: 32,
                              width: 32,
                              child: IconButton(
                                icon: Icon(
                                  controller.isPlaying.value
                                      ? Icons.pause
                                      : Icons.play_arrow,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                    minWidth: 32, minHeight: 32),
                                onPressed: controller.togglePlayPause,
                              ),
                            )),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Obx(() {
                                final position = controller
                                    .currentPosition.value.inSeconds
                                    .toDouble();
                                final duration = controller
                                    .totalDuration.value.inSeconds
                                    .toDouble();

                                return SliderTheme(
                                  data: SliderTheme.of(context).copyWith(
                                    trackHeight: 4,
                                    thumbShape: const RoundSliderThumbShape(
                                        enabledThumbRadius: 6),
                                    thumbColor: Colors.white,
                                    activeTrackColor: AppColors.primaryColor,
                                    inactiveTrackColor: Colors.white38,
                                    overlayColor: Colors.blue.withOpacity(0.3),
                                    padding:
                                    const EdgeInsets.only(right: 15, left: 3),
                                  ),
                                  child: Slider(
                                    min: 0,
                                    max: duration > 0 ? duration : 1,
                                    value: position.clamp(0.0, duration),
                                    onChanged: controller.seekTo,
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
