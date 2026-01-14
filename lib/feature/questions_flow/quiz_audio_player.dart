import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/const/app_colors.dart';
import 'audio_player_controller.dart';

class QuizAudioPlayer extends StatefulWidget {
  const QuizAudioPlayer({super.key,  this.document});

  final String? document;

  @override
  State<QuizAudioPlayer> createState() => _QuizAudioPlayerState();
}

class _QuizAudioPlayerState extends State<QuizAudioPlayer> {
  final AudioPlayerController audioPlayerController = Get.find<AudioPlayerController>();

  @override
  void initState() {
    super.initState();
    audioPlayerController.togglePlayPause(audioUrl: widget.document ?? "");

  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final pos = audioPlayerController.position.value;
      final dur = audioPlayerController.duration.value;

      return Container(
        height: 35,
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(25),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                audioPlayerController.togglePlayPause(audioUrl: widget.document ?? "");
              },
              child: Icon(
                audioPlayerController.isPlaying.value ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
                size: 28,
              ),
            ),

            SizedBox(width: 10),

            Expanded(
            child: Slider(
            activeColor: AppColors.white,
            inactiveColor: const Color(0xFFD3D3D3),
            value: pos.inSeconds.toDouble().clamp(
            0.0,
            dur.inSeconds.toDouble() > 0 ? dur.inSeconds.toDouble() : 1.0
            ),
            min: 0,
            max: dur.inSeconds.toDouble() > 0 ? dur.inSeconds.toDouble() : (pos.inSeconds.toDouble() > 0 ? pos.inSeconds.toDouble() : 1.0),
      onChanged: (value) {
      audioPlayerController.seek(Duration(seconds: value.toInt()));
      },
      ),
      ),

            GestureDetector(
              onTap: () {
                audioPlayerController.changeSpeed();
              },
              child: Text(
                "${audioPlayerController.speed.value}X",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );
    });
  }
}
