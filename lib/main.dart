import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DigitalPictureFrame(),
    );
  }
}

class DigitalPictureFrame extends StatefulWidget {
  const DigitalPictureFrame({super.key});

  @override
  State<DigitalPictureFrame> createState() => _DigitalPictureFrameState();
}

class _DigitalPictureFrameState extends State<DigitalPictureFrame> {
 
  final List<String> imagePaths = [
    "assets/pineapplee1.jpg",
    "assets/pineapplee2.jpg",
    "assets/pineapplee3.jpg",
    "assets/pineapplee4.jpg",
  ];

  int _currentIndex = 0;
  bool _isPaused = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startRotation();
  }

  // Automatically rotate every 10 seconds
  void _startRotation() {
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (!_isPaused) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % imagePaths.length;
        });
      }
    });
  }

  // Pause / Resume button
  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final borderWidth = screenSize.width * 0.05;

    return Scaffold(
      backgroundColor: Colors.yellow.shade50,
      appBar: AppBar(
        title: const Text("🍍 Pineapple Digital Picture Frame"),
        backgroundColor: Colors.amber.shade700,
      ),
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
          padding: EdgeInsets.all(borderWidth / 2),
          decoration: BoxDecoration(
            color: Colors.amber.shade100,
            border: Border.all(color: Colors.orange.shade700, width: borderWidth),
            borderRadius: BorderRadius.circular(32),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 12,
                spreadRadius: 4,
                offset: Offset(4, 4),
              ),
            ],
          ),
          // Image display area
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              imagePaths[_currentIndex],
              fit: BoxFit.cover,
              width: screenSize.width * 0.85,
              height: screenSize.height * 0.65,
              filterQuality: FilterQuality.high, // Best resolution for Android/iOS
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _togglePause,
        backgroundColor: Colors.orange.shade700,
        child: Icon(_isPaused ? Icons.play_arrow : Icons.pause, size: 30),
      ),
    );
  }
}
