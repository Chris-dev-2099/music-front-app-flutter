import 'package:app_music_front_ciaf/modules/home/data/mock_songs.dart';
import 'package:get/get.dart';
import '../models/song_model.dart';
import '../../player/controllers/player_controller.dart';

class HomeController extends GetxController {

  final playerController = Get.find<PlayerController>();
  final songs = <SongModel>[].obs;

  @override
  void onInit() {

    songs.assignAll(mockSongs);

    super.onInit();
  }

  void toggleFavorite(SongModel song) {

    song.isFavorite = !song.isFavorite;

    songs.refresh();
  }

  void playSong(SongModel song) {
    playerController.playSong(song);
  }

}