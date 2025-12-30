import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class VideoQuestionPlayer extends GetxController {
  final String videoUrl;

  VideoQuestionPlayer({required this.videoUrl});

  late VideoPlayerController videoPlayerController;

  var isInitialized = false.obs;
  var isPlaying = false.obs;
  var currentPosition = Duration.zero.obs;
  var totalDuration = Duration.zero.obs;

  @override
  void onInit() {
    super.onInit();
    initVideo(videoUrl);
  }

  void initVideo(String url) {
    videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(url))
      ..initialize().then((_) {
        totalDuration.value = videoPlayerController.value.duration;
        isInitialized.value = true;

        videoPlayerController.play();
        isPlaying.value = true;

        videoPlayerController.addListener(() {
          currentPosition.value = videoPlayerController.value.position;
          isPlaying.value = videoPlayerController.value.isPlaying;
        });
      });
  }

  void togglePlayPause() {
    if (videoPlayerController.value.isPlaying) {
      videoPlayerController.pause();
    } else {
      videoPlayerController.play();
    }
    isPlaying.value = videoPlayerController.value.isPlaying;
  }

  void seekTo(double seconds) {
    final newPosition = Duration(seconds: seconds.toInt());
    videoPlayerController.seekTo(newPosition);
  }
  void pause() {
    videoPlayerController.pause();
    isPlaying.value = false;
  }



  @override
  void onClose() {
    videoPlayerController.pause();
    videoPlayerController.dispose();
    super.onClose();
  }
}
 