import 'package:flutter/material.dart';

import '../models/song_model.dart';

class SongCard extends StatelessWidget {

  final SongModel song;

  final VoidCallback onTap;

  const SongCard({
    super.key,
    required this.song,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: Container(
        width: 170,
        margin: const EdgeInsets.only(right: 16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(18),

              child: Image.network(
                song.imageUrl,
                width: 170,
                height: 170,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              song.title,

              maxLines: 1,

              overflow: TextOverflow.ellipsis,

              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              song.artist,

              style: const TextStyle(
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}