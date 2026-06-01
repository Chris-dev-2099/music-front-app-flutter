class PlaylistModel {
  final int id;
  final String name;
  final String description;

  PlaylistModel({
    required this.id,
    required this.name,
    required this.description,
  });

  factory PlaylistModel.fromJson(Map<String, dynamic> json,) {
    return PlaylistModel(
      id: json['id_playlist'],
      name: json['nombre_playlist'] ?? '',
      description: json['descripcion_playlist'] ?? '',
    );
  }
}