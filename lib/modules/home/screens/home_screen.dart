import 'package:app_music_front_ciaf/routes/routes.dart';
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'Hola 👋',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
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

                        scrollDirection: Axis.horizontal,

                        itemCount: controller.songs.length,

                        itemBuilder: (_, index) {

                          final song = controller.songs[index];

                          return SongCard(

                            song: song,

                            onTap: () {
                              controller.playSong(song);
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

                      itemCount: controller.songs.length,

                      itemBuilder: (_, index) {

                        final song =
                        controller.songs[index];

                        return SongTile(

                          song: song,

                          onTap: () {
                            controller.playSong(song);
                          },

                          onFavorite: () {
                            controller.toggleFavorite(song);
                          },
                        );
                      },
                    ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),

              if (playerController.currentSong.value != null)

                Positioned(

                  left: 0,
                  right: 0,
                  bottom: 0,

                  child: MiniPlayer(
                    song: playerController.currentSong.value!,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}