import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
// import '../../home/data/mock_songs.dart';
import '../../home/models/song_model.dart';

class PlayerController extends GetxController {

  final audioPlayer = AudioPlayer();
  final playlist = <SongModel>[].obs;
  final currentIndex = 0.obs;

  final currentSong = Rxn<SongModel>();
  final isPlaying = false.obs;
  final position = Duration.zero.obs;
  final duration = Duration.zero.obs;

  @override
  void onInit() {
    // audioPlayer.playerStateStream.listen((state) {
    //   isPlaying.value = state.playing;
    // });

    audioPlayer.positionStream.listen((p) {
      position.value = p;
    });

    audioPlayer.durationStream.listen((d) {
      duration.value = d ?? Duration.zero;
    });

    audioPlayer.playerStateStream.listen((state) {
      isPlaying.value = state.playing;
      if (state.processingState == ProcessingState.completed) {
        nextSong();
      }
    });

    super.onInit();
  }

  Future<void> playSong(SongModel song) async {
    try {
      currentSong.value = song;
      currentIndex.value =
          playlist.indexWhere(
                (s) => s.id == song.id,
          );
      await audioPlayer.setUrl(
        song.audioUrl,
      );
      await audioPlayer.play();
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

  Future<void> nextSong() async {
    if (playlist.isEmpty) return;
    int nextIndex = currentIndex.value + 1;
    if (nextIndex >= playlist.length) {
      nextIndex = 0;
    }
    final nextSong = playlist[nextIndex];
    await playSong(nextSong);
  }

  Future<void> previousSong() async {
    if (playlist.isEmpty) return;
    int previousIndex = currentIndex.value - 1;
    if (previousIndex < 0) {
      previousIndex = playlist.length - 1;
    }
    final previousSong = playlist[previousIndex];
    await playSong(previousSong);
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