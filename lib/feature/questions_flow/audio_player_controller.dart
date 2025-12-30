import 'package:get/get.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioPlayerController extends GetxController {
  final AudioPlayer audioPlayer = AudioPlayer();

  var isPlaying = false.obs;
  var position = Duration.zero.obs;
  var duration = Duration.zero.obs;
  var speed = 1.0.obs;

  void togglePlayPause({required String? audioUrl}) async {
    if (audioUrl == null) return;

    if (isPlaying.value) {
      await audioPlayer.pause();
    } else {
      await audioPlayer.play(UrlSource(audioUrl));
    }
  }

  Future<void> seek(Duration position) async {
    await audioPlayer.seek(position);
  }

  void changeSpeed() {
    if (speed.value == 1.0) {
      speed.value = 1.5;
    } else if (speed.value == 1.5) {
      speed.value = 2.0;
    } else {
      speed.value = 1.0;
    }
    audioPlayer.setPlaybackRate(speed.value);
  }

  @override
  void onInit() {
    super.onInit();

    audioPlayer.onPlayerStateChanged.listen((state) {
      isPlaying.value = state == PlayerState.playing;
    });

    audioPlayer.onDurationChanged.listen((d) {
      duration.value = d;
    });

    audioPlayer.onPositionChanged.listen((p) {
      position.value = p;
    });
  }




  @override
  void onClose() {
    audioPlayer.dispose();
    super.onClose();
  }
}
