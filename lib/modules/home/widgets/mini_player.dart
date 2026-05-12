import 'dart:ui';
import 'package:app_music_front_ciaf/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../player/controllers/player_controller.dart';
import '../models/song_model.dart';

class MiniPlayer extends StatelessWidget {

  final SongModel song;

  const MiniPlayer({
    super.key,
    required this.song,
  });

  @override
  Widget build(BuildContext context) {

    final playerController =
    Get.find<PlayerController>();

    return GestureDetector(

      onTap: () {
        Get.toNamed(
          AppRoutes.player,
        );
      },

      child: Container(

        height: 75,

        margin: const EdgeInsets.fromLTRB(
          16,
          0,
          16,
          16,
        ),

        child: ClipRRect(

          borderRadius: BorderRadius.circular(18),

          child: BackdropFilter(

            filter: ImageFilter.blur(
              sigmaX: 10,
              sigmaY: 10,
            ),

            child: Container(

              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),

              decoration: BoxDecoration(

                color: Colors.white.withOpacity(0.08),

                borderRadius:
                BorderRadius.circular(18),

                border: Border.all(
                  color: Colors.white12,
                ),
              ),

              child: Row(
                children: [

                  Hero(

                    tag: song.id,

                    child: ClipRRect(

                      borderRadius:
                      BorderRadius.circular(12),

                      child: Image.network(
                        song.imageUrl,

                        width: 55,
                        height: 55,

                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(

                    child: Column(

                      mainAxisAlignment:
                      MainAxisAlignment.center,

                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(
                          song.title,

                          maxLines: 1,

                          overflow:
                          TextOverflow.ellipsis,

                          style: const TextStyle(
                            fontWeight:
                            FontWeight.w600,

                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 3),

                        Text(
                          song.artist,

                          maxLines: 1,

                          overflow:
                          TextOverflow.ellipsis,

                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 10),

                  Obx(
                    () => IconButton(
                      onPressed: () {
                        playerController
                            .togglePlay();
                      },
                      icon: Icon(
                        playerController
                            .isPlaying.value
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}