import 'package:flutter/material.dart';

class PlayerControls extends StatelessWidget {

  final bool isPlaying;

  final VoidCallback onPlayPause;

  final VoidCallback onNext;

  final VoidCallback onPrevious;

  const PlayerControls({
    super.key,
    required this.isPlaying,
    required this.onPlayPause,
    required this.onNext,
    required this.onPrevious,
  });

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment:
      MainAxisAlignment.center,

      children: [

        IconButton(

          onPressed: onPrevious,

          icon: const Icon(
            Icons.skip_previous_rounded,
            size: 42,
          ),
        ),

        const SizedBox(width: 20),

        GestureDetector(

          onTap: onPlayPause,

          child: Container(

            width: 85,
            height: 85,

            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),

            child: Icon(
              isPlaying
                  ? Icons.pause_rounded
                  : Icons.play_arrow_rounded,

              color: Colors.black,
              size: 45,
            ),
          ),
        ),

        const SizedBox(width: 20),

        IconButton(

          onPressed: onNext,

          icon: const Icon(
            Icons.skip_next_rounded,
            size: 42,
          ),
        ),
      ],
    );
  }
}