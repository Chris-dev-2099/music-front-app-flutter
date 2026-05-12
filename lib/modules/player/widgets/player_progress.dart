import 'package:flutter/material.dart';

class PlayerProgress extends StatelessWidget {

  final Duration position;

  final Duration duration;

  final Function(double) onChanged;

  const PlayerProgress({
    super.key,
    required this.position,
    required this.duration,
    required this.onChanged,
  });

  String formatDuration(Duration d) {

    final minutes =
    d.inMinutes.remainder(60);

    final seconds =
    d.inSeconds.remainder(60);

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        Slider(

          value: position.inSeconds.toDouble(),

          max: duration.inSeconds.toDouble() == 0
              ? 1
              : duration.inSeconds.toDouble(),

          onChanged: onChanged,
        ),

        Row(
          mainAxisAlignment:
          MainAxisAlignment.spaceBetween,

          children: [

            Text(
              formatDuration(position),
            ),

            Text(
              formatDuration(duration),
            ),
          ],
        ),
      ],
    );
  }
}