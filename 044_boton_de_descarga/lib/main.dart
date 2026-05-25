// Recipe: Download button
// https://docs.flutter.dev/cookbook/effects/download-button
import 'dart:async';
import 'package:flutter/material.dart';
enum DStatus { notDownloaded, fetching, downloading, downloaded }
void main() => runApp(const MaterialApp(home: DownloadDemo()));
class DownloadDemo extends StatefulWidget {
  const DownloadDemo({super.key});
  @override
  State<DownloadDemo> createState() => _DownloadDemoState();
}
class _DownloadDemoState extends State<DownloadDemo> {
  DStatus status = DStatus.notDownloaded;
  double progress = 0;
  Future<void> _start() async {
    setState(() { status = DStatus.fetching; progress = 0; });
    await Future.delayed(const Duration(milliseconds: 600));
    setState(() => status = DStatus.downloading);
    for (var i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 200));
      if (mounted) setState(() => progress = i / 10);
    }
    if (mounted) setState(() => status = DStatus.downloaded);
  }
  @override
  Widget build(BuildContext context) {
    Widget label;
    switch (status) {
      case DStatus.notDownloaded: label = const Text('DOWNLOAD'); break;
      case DStatus.fetching: label = const Text('FETCHING'); break;
      case DStatus.downloading:
        label = Text('${(progress*100).toInt()}%'); break;
      case DStatus.downloaded: label = const Text('OPEN'); break;
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Download button')),
      body: Center(child: GestureDetector(
        onTap: status == DStatus.notDownloaded ? _start : null,
        child: Stack(alignment: Alignment.center, children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: status == DStatus.downloading ? 200 : 150,
            height: 44,
            decoration: BoxDecoration(
              color: status == DStatus.downloaded ? Colors.green : Colors.blue,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Center(child: DefaultTextStyle(
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              child: label)),
          ),
          if (status == DStatus.downloading)
            Positioned.fill(child: Padding(padding: const EdgeInsets.all(4),
              child: ClipRRect(borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(value: progress,
                  backgroundColor: Colors.transparent,
                  color: Colors.white24)))),
        ]),
      )),
    );
  }
}
