import 'package:app_music_front_ciaf/modules/playlist/playlist_controller.dart';
import 'package:app_music_front_ciaf/modules/playlist/screens/playlist_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlaylistScreen extends StatelessWidget {
  PlaylistScreen({super.key});

  final PlaylistController controller = Get.put(PlaylistController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Playlists'),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.showCreatePlaylistModal(
            context,
            controller,
          );
        },
        child: const Icon(Icons.add),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.playlists.isEmpty) {
          return const Center(
            child: Text(
              'No hay playlists creadas',
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.playlists.length,
          itemBuilder: (context, index) {
            final playlist =
            controller.playlists[index];

            return Card(
              margin: const EdgeInsets.only(
                bottom: 12,
              ),
              child: ListTile(
                leading: const Icon(
                  Icons.queue_music,
                ),

                title: Text(
                  playlist.name,
                ),

                subtitle: Text(
                  playlist.description,
                ),

                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () async {
                    final confirm =
                    await Get.dialog<bool>(
                      AlertDialog(
                        title: const Text(
                          'Eliminar playlist',
                        ),
                        content: const Text(
                          '¿Deseas eliminar esta playlist?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Get.back(
                                  result: false,
                                ),
                            child: const Text(
                              'Cancelar',
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () =>
                                Get.back(
                                  result: true,
                                ),
                            child: const Text(
                              'Eliminar',
                            ),
                          ),
                        ],
                      ),
                    );

                    if (confirm == true) {
                      await controller.deletePlaylist(
                        playlist.id,
                      );
                    }
                  },
                ),

                onTap: () {
                  Get.to(
                        () => PlaylistDetailScreen(
                      playlistId:
                      playlist.id,
                      playlistName:
                      playlist.name,
                    ),
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}