import 'package:flutter/material.dart';
import 'drum_pad.dart';

void main() {
  runApp(RealDrumApp());
}

class RealDrumApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Real Drum',
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            children: [
              Row(
                children: const [
                  DrumPad(
                    soundFile: 'crash.mp3',
                    color: Colors.red,
                    label: 'Kick',
                  ),
                  DrumPad(
                    soundFile: 'snare.mp3',
                    color: Colors.blue,
                    label: 'Snare',
                  ),
                ],
              ),
              Row(
                children: const [
                  DrumPad(
                    soundFile: 'kick-bass.mp3',
                    color: Colors.green,
                    label: 'kick-bass',
                  ),
                  DrumPad(
                    soundFile: 'tom-1.mp3',
                    color: Colors.orange,
                    label: 'Tom-1',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
