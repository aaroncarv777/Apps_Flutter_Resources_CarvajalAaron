// Quickstart: Platform adaptive design
// https://docs.flutter.dev/platform-integration/platform-adaptations
import 'dart:io' show Platform;
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

bool get isIOS => !kIsWeb && Platform.isIOS;

void main() => runApp(const PlatApp());
class PlatApp extends StatelessWidget {
  const PlatApp({super.key});
  @override
  Widget build(BuildContext context) {
    if (isIOS) return const CupertinoApp(home: IosPage());
    return const MaterialApp(home: AndroidPage());
  }
}
class AndroidPage extends StatelessWidget {
  const AndroidPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Material design')),
    body: const Center(child: Text('Layout Android (Material)')),
    floatingActionButton: FloatingActionButton(
      onPressed: () {}, child: const Icon(Icons.add)),
  );
}
class IosPage extends StatelessWidget {
  const IosPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Cupertino design')),
    child: Center(child: CupertinoButton.filled(
      onPressed: () {}, child: const Text('Botón iOS'))),
  );
}
