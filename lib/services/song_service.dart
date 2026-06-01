import 'package:app_music_front_ciaf/services/api_services.dart';
import '../modules/home/models/song_model.dart';

class SongService {
  static Future<List<SongModel>>
  getSongs() async {
    try {
      final response = await ApiService.dio.get('/song',);
      final List songs = response.data['data'];
      return songs.map((song) {
        return SongModel(
          id: song['id_cancion'],
          title: song['nombre_cancion'],
          artist: song['artista_cancion'],
          imageUrl: song['imagen'],
          audioUrl: song['url'],
        );
      }).toList();
    } catch (e) {
      throw Exception(
        'Error obteniendo canciones',
      );
    }
  }
}