import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MusicWidget());
}

class MusicWidget extends StatelessWidget {
  const MusicWidget({super.key});

  Future<void> playMusic(int musicNumber) async {
    final player = AudioPlayer();
    await player.play(AssetSource('music-$musicNumber.mp3'));
  }

  Widget myButton({
    required int musicNumber,
    required Color buttonColor,
    required String buttonText,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 1.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: buttonColor,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
            padding: const EdgeInsets.only(left: 20.0),
          ),
          onPressed: () {
            playMusic(musicNumber);
          },
          child: Row(
            children: [
              Icon(
                Icons.music_note,
                color: buttonColor,
              ),
              const SizedBox(width: 20.0),
              Text(
                buttonText,
                style: TextStyle(
                  color: buttonColor,
                  fontSize: 20.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.purple[300],
        appBar: AppBar(
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
          title: const Text('نغمات'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            myButton(
              musicNumber: 1,
              buttonColor: Colors.red,
              buttonText: 'Samsung Galaxy',
            ),
            myButton(
              musicNumber: 2,
              buttonColor: Colors.green,
              buttonText: 'Samsung Note',
            ),
            myButton(
              musicNumber: 3,
              buttonColor: Colors.black,
              buttonText: 'Nokia',
            ),
            myButton(
              musicNumber: 4,
              buttonColor: Colors.orange,
              buttonText: 'iPhone 11',
            ),
            myButton(
              musicNumber: 5,
              buttonColor: Colors.blue,
              buttonText: 'Whatsapp',
            ),
            myButton(
              musicNumber: 6,
              buttonColor: Colors.purple,
              buttonText: 'Samsung S7',
            ),
            myButton(
              musicNumber: 7,
              buttonColor: Colors.black,
              buttonText: 'iPhone 6',
            ),
          ],
        ),
      ),
    );
  }
}
