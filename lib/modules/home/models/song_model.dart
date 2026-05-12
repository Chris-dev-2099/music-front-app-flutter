class SongModel {

  final int id;

  final String title;

  final String artist;

  final String imageUrl;

  final String audioUrl;

  bool isFavorite;

  SongModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.imageUrl,
    required this.audioUrl,
    this.isFavorite = false,
  });
}