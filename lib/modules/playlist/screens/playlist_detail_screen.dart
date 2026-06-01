import 'package:app_music_front_ciaf/modules/playlist/playlist_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlaylistDetailScreen extends StatefulWidget {
  final int playlistId;
  final String playlistName;

  const PlaylistDetailScreen({
    super.key,
    required this.playlistId,
    required this.playlistName,
  });

  @override
  State<PlaylistDetailScreen> createState() => _PlaylistDetailScreenState();
}

class _PlaylistDetailScreenState extends State<PlaylistDetailScreen> {
  final PlaylistController controller = Get.find<PlaylistController>();

  @override
  void initState() {
    super.initState();

    controller.loadPlaylist(
      widget.playlistId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.playlistName,
        ),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child:
            CircularProgressIndicator(),
          );
        }

        if (controller.playlistSongs.isEmpty) {
          return const Center(
            child: Text(
              'Esta playlist no tiene canciones',
            ),
          );
        }

        return ListView.builder(
          itemCount:
          controller.playlistSongs.length,
          itemBuilder: (context, index) {
            final song =
            controller.playlistSongs[index];

            return ListTile(
              leading: ClipRRect(
                borderRadius:
                BorderRadius.circular(8),
                child: Image.network(
                  song.imageUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),

              title: Text(
                song.title,
              ),

              subtitle: Text(
                song.artist,
              ),
            );
          },
        );
      }),
    );
  }
}