import 'package:app_music_front_ciaf/modules/home/models/song_model.dart';
import 'package:app_music_front_ciaf/modules/playlist/models/playlist_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../services/playlist_service.dart';

class PlaylistController extends GetxController {

  final playlists =<PlaylistModel>[].obs;
  final playlistSongs = <SongModel>[].obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    loadPlaylists();
    super.onInit();
  }

  Future<void> loadPlaylist(int id,) async {
    try {
      isLoading.value = true;
      final response = await PlaylistService.getPlaylist(id);
      playlistSongs.value = (response['songs'] as List)
        .map((e) => SongModel.fromJson(e),
      ).toList();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadPlaylists() async {
    try {
      isLoading.value = true;
      final response = await PlaylistService.getPlaylists();
      playlists.value = response.map<PlaylistModel>(
        (e) => PlaylistModel.fromJson(e),
      ).toList();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> createPlaylist({required String name, required String description,}) async {
    await PlaylistService.createPlaylist(
      name: name,
      description: description,
    );
    await loadPlaylists();
  }

  void showCreatePlaylistModal(BuildContext context, PlaylistController controller,) {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller:
              nameController,
              decoration:
              const InputDecoration(
                hintText:
                'Nombre playlist',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller:
              descriptionController,
              decoration:
              const InputDecoration(
                hintText:
                'Descripción',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await controller.createPlaylist(
                  name: nameController.text,
                  description: descriptionController.text,
                );
                nameController.dispose();
                descriptionController.dispose();
                Get.back();
              },
              child: const Text(
                'Crear',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> deletePlaylist(int id) async {
    await PlaylistService.deletePlaylist(id);
    await loadPlaylists();
  }



}