import 'package:app_music_front_ciaf/modules/home/models/song_model.dart';
import 'package:get/get.dart';
import '../../../services/favorite_service.dart';

class FavoriteController extends GetxController {

  final favorites = <SongModel>[].obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    loadFavorites();
    super.onInit();
  }

  Future<void> loadFavorites() async {
    try {
      isLoading.value = true;
      final response = await FavoriteService.getFavorites();
      favorites.value = (response as List).map(
        (e) => SongModel.fromJson(e),
        ).toList();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> removeFavorite(int songId,) async {
    await FavoriteService.removeFavorite(songId,);
    favorites.removeWhere((song) => song.id == songId,);
  }
}