import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class DrumPad extends StatelessWidget {
  final String soundFile;
  final Color color;
  final String label;

  const DrumPad({
    Key? key,
    required this.soundFile,
    required this.color,
    required this.label,
  }) : super(key: key);

  void _playSound() {
    final player = AudioPlayer();
    player.play(AssetSource('sounds/$soundFile'));
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: _playSound,
        child: Container(
          color: color,
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
