// Quickstart: Background isolate channels
// https://docs.flutter.dev/platform-integration/platform-channels#executing-channel-handlers-on-background-threads
//
// Demo: spawnea un long-lived isolate con comunicación bidireccional
// via SendPort/ReceivePort (workers de cómputo intensivo).
import 'dart:async';
import 'dart:isolate';
import 'package:flutter/material.dart';

void _worker(SendPort main) {
  final port = ReceivePort();
  main.send(port.sendPort);
  port.listen((msg) {
    if (msg is int) {
      var sum = 0;
      for (var i = 0; i <= msg; i++) sum += i;
      main.send('Sum(1..$msg) = $sum');
    }
  });
}

void main() => runApp(const MaterialApp(home: BgIsoPage()));
class BgIsoPage extends StatefulWidget {
  const BgIsoPage({super.key});
  @override
  State<BgIsoPage> createState() => _S();
}
class _S extends State<BgIsoPage> {
  SendPort? _send;
  final messages = <String>[];
  @override
  void initState() { super.initState(); _spawn(); }
  Future<void> _spawn() async {
    final rec = ReceivePort();
    await Isolate.spawn(_worker, rec.sendPort);
    rec.listen((msg) {
      if (msg is SendPort) _send = msg;
      else if (msg is String) setState(() => messages.add(msg));
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Background isolate')),
    body: Column(children: [
      Padding(padding: const EdgeInsets.all(16),
        child: FilledButton(
          onPressed: _send == null ? null : () => _send!.send(1000000),
          child: const Text('Pedir cómputo al isolate'))),
      Expanded(child: ListView(children: [
        for (var m in messages) ListTile(title: Text(m)),
      ])),
    ]),
  );
}
