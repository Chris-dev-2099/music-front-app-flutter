import 'package:app_music_front_ciaf/services/api_services.dart';

class FavoriteService {

  static Future<List<dynamic>> getFavorites() async {

    final response =
    await ApiService.dio.get('/favorites');

    return response.data['data'];
  }

  static Future<void> addFavorite(
      int songId,
      ) async {

    await ApiService.dio.post(
      '/favorites',
      data: {
        'cancion_id': songId,
      },
    );
  }

  static Future<void> removeFavorite(
      int songId,
      ) async {

    await ApiService.dio.delete(
      '/favorites/$songId',
    );
  }
}