import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';

import '../../home/models/song_model.dart';

class PlayerController extends GetxController {

  final audioPlayer = AudioPlayer();

  final currentSong = Rxn<SongModel>();

  final isPlaying = false.obs;

  final position = Duration.zero.obs;

  final duration = Duration.zero.obs;

  @override
  void onInit() {

    audioPlayer.playerStateStream.listen((state) {

      isPlaying.value = state.playing;
    });

    audioPlayer.positionStream.listen((p) {

      position.value = p;
    });

    audioPlayer.durationStream.listen((d) {

      duration.value = d ?? Duration.zero;
    });

    super.onInit();
  }

  Future<void> playSong(SongModel song) async {
    try {
      currentSong.value = song;
      print(song.audioUrl);
      await audioPlayer.setUrl(
        song.audioUrl,
      );
      await audioPlayer.play();
      print('PLAYING');
    } catch (e) {
      print('ERROR PLAYER: $e');
    }
  }

  void togglePlay() {

    if (audioPlayer.playing) {
      audioPlayer.pause();
    } else {
      audioPlayer.play();
    }
  }

  void seek(Duration newPosition) {

    audioPlayer.seek(newPosition);
  }

  @override
  void onClose() {

    audioPlayer.dispose();

    super.onClose();
  }
}