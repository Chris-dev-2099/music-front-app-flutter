import 'package:app_music_front_ciaf/modules/home/data/mock_songs.dart';
import 'package:get/get.dart';
import '../models/song_model.dart';
import '../../player/controllers/player_controller.dart';
import '../../../services/song_service.dart';

class HomeController extends GetxController {

  final playerController = Get.find<PlayerController>();
  final songs = <SongModel>[].obs;

  @override
  void onInit() {
    loadSongs();
    super.onInit();
  }

  Future<void> loadSongs() async {
    try {
      final response = await SongService.getSongs();
      songs.assignAll(response);
      playerController.playlist.assignAll(response);
    } catch (e) {
      Get.snackbar(
        'Error',
        'No se pudieron cargar canciones',
      );
    }
  }

  void toggleFavorite(SongModel song) {

    song.isFavorite = !song.isFavorite;

    songs.refresh();
  }

  void playSong(SongModel song) {
    playerController.playSong(song);
  }

}