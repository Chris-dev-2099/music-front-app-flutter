import 'package:app_music_front_ciaf/modules/playlist/playlists_screen.dart';
import 'package:app_music_front_ciaf/routes/routes.dart';
import 'package:app_music_front_ciaf/services/favorite_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/mini_player.dart';
import '../widgets/section_title.dart';
import '../widgets/song_card.dart';
import '../widgets/song_tile.dart';
import '../../player/controllers/player_controller.dart';

class HomeScreen extends GetView<HomeController> {
  final playerController = Get.find<PlayerController>();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(
              () => Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Hola 👋',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            Get.toNamed(
                              AppRoutes.favorites,
                            );
                          },
                          icon: const Icon(
                            Icons.favorite,
                            color: Colors.red,
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            Get.to(
                              () => PlaylistScreen(),
                            );
                          },
                          icon: const Icon(
                            Icons.queue_music,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.all(
                        16,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius:
                        BorderRadius.circular(
                          16,
                        ),
                      ),
                      child: Row(
                        children: const [
                          Icon(
                            Icons.library_music,
                            size: 32,
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Explora tus canciones favoritas y organiza playlists personalizadas.',
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    const SectionTitle(
                      title: 'Recomendados',
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      height: 250,
                      child: ListView.builder(
                        scrollDirection:
                        Axis.horizontal,
                        itemCount:
                        controller.songs.length,
                        itemBuilder: (_, index) {
                          final song =
                          controller.songs[index];

                          return SongCard(
                            song: song,
                            onTap: () {
                              controller.playSong(
                                song,
                              );

                              Get.toNamed(
                                AppRoutes.player,
                              );
                            },
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 30),

                    const SectionTitle(
                      title: 'Tus canciones',
                    ),

                    const SizedBox(height: 20),

                    ListView.builder(
                      shrinkWrap: true,
                      physics:
                      const NeverScrollableScrollPhysics(),
                      itemCount:
                      controller.songs.length,
                      itemBuilder: (_, index) {
                        final song =
                        controller.songs[index];

                        return SongTile(
                          song: song,

                          onTap: () {
                            controller.playSong(
                              song,
                            );
                          },

                          onFavorite: () async {
                            await FavoriteService
                                .addFavorite(
                              song.id,
                            );
                          },
                        );
                      },
                    ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),

              if (playerController
                  .currentSong.value !=
                  null)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: MiniPlayer(
                    song: playerController
                        .currentSong.value!,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}