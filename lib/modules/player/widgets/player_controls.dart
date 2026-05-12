import 'package:flutter/material.dart';

class PlayerControls extends StatelessWidget {

  final bool isPlaying;

  final VoidCallback onPlayPause;

  const PlayerControls({
    super.key,
    required this.isPlaying,
    required this.onPlayPause,
  });

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment:
      MainAxisAlignment.center,

      children: [

        IconButton(
          onPressed: () {},

          icon: const Icon(
            Icons.skip_previous,
            size: 40,
          ),
        ),

        const SizedBox(width: 20),

        GestureDetector(

          onTap: onPlayPause,

          child: Container(

            width: 80,
            height: 80,

            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),

            child: Icon(
              isPlaying
                  ? Icons.pause
                  : Icons.play_arrow,

              color: Colors.black,
              size: 40,
            ),
          ),
        ),

        const SizedBox(width: 20),

        IconButton(
          onPressed: () {},

          icon: const Icon(
            Icons.skip_next,
            size: 40,
          ),
        ),
      ],
    );
  }
}