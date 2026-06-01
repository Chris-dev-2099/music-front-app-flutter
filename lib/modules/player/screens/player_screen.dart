import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/player_controller.dart';

import '../widgets/player_controls.dart';
import '../widgets/player_progress.dart';

class PlayerScreen extends GetView<PlayerController> {

  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Obx(() {

          final song =
              controller.currentSong.value;

          if (song == null) {
            return const Center(
              child: Text('No song selected'),
            );
          }

          return Padding(

            padding: const EdgeInsets.all(24),

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                IconButton(
                  onPressed: () {
                    Get.back();
                  },

                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    size: 35,
                  ),
                ),

                const SizedBox(height: 30),

                Center(
                  child: Hero(
                    tag: song.id,
                    child: ClipRRect(
                      borderRadius:
                      BorderRadius.circular(24),
                      child: Image.network(
                        song.imageUrl,
                        width: 320,
                        height: 320,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                Text(
                  song.title,

                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  song.artist,

                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 30),

                PlayerProgress(

                  position:
                  controller.position.value,

                  duration:
                  controller.duration.value,

                  onChanged: (value) {

                    controller.seek(
                      Duration(
                        seconds: value.toInt(),
                      ),
                    );
                  },
                ),

                const Spacer(),

                PlayerControls(
                  isPlaying: controller.isPlaying.value,
                  onPlayPause: controller.togglePlay,
                  onNext: controller.nextSong,
                  onPrevious: controller.previousSong,
                ),

                const SizedBox(height: 40),
              ],
            ),
          );
        }),
      ),
    );
  }
}