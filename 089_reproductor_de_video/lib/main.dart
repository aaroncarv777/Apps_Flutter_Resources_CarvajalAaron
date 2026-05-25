// Recipe: Play/pause video (demo simplificado sin video_player)
// https://docs.flutter.dev/cookbook/plugins/play-video
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: VideoDemo()));
class VideoDemo extends StatefulWidget {
  const VideoDemo({super.key});
  @override
  State<VideoDemo> createState() => _VideoDemoState();
}
class _VideoDemoState extends State<VideoDemo> {
  bool playing = false;
  double progress = 0;
  Timer? _t;
  void _toggle() {
    setState(() => playing = !playing);
    _t?.cancel();
    if (playing) {
      _t = Timer.periodic(const Duration(milliseconds: 100), (_) {
        setState(() {
          progress += 0.01;
          if (progress >= 1) { progress = 1; playing = false; _t?.cancel(); }
        });
      });
    }
  }
  @override
  void dispose() { _t?.cancel(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Play/pause video')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(width: 320, height: 180, color: Colors.black,
        child: const Center(child: Icon(Icons.movie, color: Colors.white24, size: 80))),
      const SizedBox(height: 16),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 24),
        child: LinearProgressIndicator(value: progress)),
      const SizedBox(height: 16),
      IconButton(iconSize: 64, icon: Icon(playing ? Icons.pause_circle : Icons.play_circle),
        onPressed: _toggle),
    ])),
  );
}
