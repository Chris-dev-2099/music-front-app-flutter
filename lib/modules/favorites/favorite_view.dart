import 'package:app_music_front_ciaf/modules/favorites/favorite_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteView
    extends GetView<FavoriteController> {

  const FavoriteView({
    super.key,
  });

  @override
  Widget build(
      BuildContext context,
      ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favoritos',
        ),
      ),

      body: Obx(() {

        if (controller.isLoading.value) {
          return const Center(
            child:
            CircularProgressIndicator(),
          );
        }

        if (controller.favorites.isEmpty) {
          return const Center(
            child: Text(
              'No tienes canciones favoritas',
            ),
          );
        }

        return ListView.builder(
          itemCount:
          controller.favorites.length,
          itemBuilder: (_, index) {

            final song =
            controller.favorites[index];

            return ListTile(

              leading: ClipRRect(
                borderRadius:
                BorderRadius.circular(
                  8,
                ),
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

              trailing: IconButton(
                icon: const Icon(
                  Icons.favorite,
                  color: Colors.red,
                ),
                onPressed: () async {
                  await controller
                      .removeFavorite(
                    song.id,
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