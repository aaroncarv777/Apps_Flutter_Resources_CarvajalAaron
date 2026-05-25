// Codelab: AdMob Ads (demo simplificado sin API key)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: AdDemo()));
class AdDemo extends StatelessWidget {
  const AdDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Awesome Drawing Quiz')),
      body: Column(children: [
        Expanded(child: Center(child: Container(
          width: 200, height: 200,
          decoration: BoxDecoration(border: Border.all(width: 3)),
          child: const Center(child: Text('🎨', style: TextStyle(fontSize: 100))),
        ))),
        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          OutlinedButton(onPressed: () {}, child: const Text('Skip')),
          FilledButton(onPressed: () {}, child: const Text('Watch ad for hint')),
        ]),
        Container(
          height: 50, color: Colors.amber[200],
          child: const Center(child: Text('[Banner Ad placeholder]')),
        ),
      ]),
    );
  }
}
