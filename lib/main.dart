import 'dart:math';
import 'package:flutter/material.dart';
import 'package:foolsday/styles.dart';

void main() {
  runApp(const BrokenVolumeApp());
}

class BrokenVolumeApp extends StatelessWidget {
  const BrokenVolumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Broken Volume Slider',
      debugShowCheckedModeBanner: false,
      home: BrokenVolumeSlider(),
    );
  }
}

class BrokenVolumeSlider extends StatefulWidget {
  const BrokenVolumeSlider({super.key});

  @override
  BrokenVolumeSliderState createState() => BrokenVolumeSliderState();
}

class BrokenVolumeSliderState extends State<BrokenVolumeSlider> {
  double value = 0.5;
  final random = Random();

  final funnyLabels = [
    "Potato",
    "113%",
    "Silent Screaming",
    "Ultra Loud (Trust Me)",
    "Whisper Mode",
    "Dangerously Quiet",
    "Please Stop Touching Me",
    "Certified Loudness",
    "Volume Level: Chaos",
    "Undefined",
  ];

  String currentLabel = "Normal";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Broken Volume Slider"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: .min,
          children: [
            Slider(
              value: value,
              onChanged: (newValue) {
                setState(() {
                  value = random.nextDouble(); // jumps randomly
                  currentLabel = funnyLabels[random.nextInt(funnyLabels.length)];
                });
              },
            ),
            const SizedBox(height: 20),
            Text(
              "Volume set to: $currentLabel",
              style: MyStyles.volume
            ),
          ],
        ),
      ),
    );
  }
}