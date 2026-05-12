import 'package:flutter/material.dart';

import '../models/song_model.dart';

class SongTile extends StatelessWidget {

  final SongModel song;

  final VoidCallback onFavorite;

  final VoidCallback onTap;

  const SongTile({
    super.key,
    required this.song,
    required this.onFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return ListTile(

      onTap: onTap,

      contentPadding: EdgeInsets.zero,

      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),

        child: Image.network(
          song.imageUrl,
          width: 55,
          height: 55,
          fit: BoxFit.cover,
        ),
      ),

      title: Text(song.title),

      subtitle: Text(song.artist),

      trailing: IconButton(

        onPressed: onFavorite,

        icon: Icon(
          song.isFavorite
              ? Icons.favorite
              : Icons.favorite_border,

          color: song.isFavorite
              ? Colors.red
              : Colors.white,
        ),
      ),
    );
  }
}