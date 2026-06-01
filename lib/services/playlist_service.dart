import 'package:app_music_front_ciaf/services/api_services.dart';

class PlaylistService {

  static Future<List<dynamic>> getPlaylists() async {
    final response = await ApiService.dio.get(
      '/playlists',
    );
    return response.data['data'];
  }

  static Future<dynamic> getPlaylist(int playlistId,) async {
    final response = await ApiService.dio.get(
      '/playlists/$playlistId',
    );
    return response.data;
  }

  static Future<void> createPlaylist({
    required String name,
    required String description,
  }) async {
    await ApiService.dio.post('/playlists',
      data: {
        'nombre_playlist': name,
        'descripcion_playlist': description,
      },
    );
  }

  static Future<void> updatePlaylist({
    required int id,
    required String name,
  }) async {
    await ApiService.dio.put('/playlists/$id',
      data: {
        'nombre_playlist': name,
      },
    );
  }

  static Future<void> deletePlaylist(int id,) async {
    await ApiService.dio.delete('/playlists/$id',);
  }

  static Future<void> addSong({
    required int playlistId,
    required int songId,
  }) async {
    await ApiService.dio.post('/playlists/$playlistId/songs',
      data: {
        'cancion_id': songId,
      },
    );
  }

  static Future<void> removeSong({
    required int playlistId,
    required int songId,
  }) async {
    await ApiService.dio.delete('/playlists/$playlistId/songs/$songId',);
  }
}