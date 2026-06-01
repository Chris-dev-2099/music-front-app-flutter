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

  factory SongModel.fromJson(Map<String, dynamic> json,) {
    return SongModel(
      id: json['id'],
      title: json['nombre_cancion'] ?? json['title'] ?? '',
      artist: json['artista'] ?? json['artist'] ?? '',
      imageUrl: json['imagen'] ?? json['image_url'] ?? '',
      audioUrl: json['audio_url'] ?? json['url_audio'] ?? '',
      isFavorite: true,
    );
  }
}