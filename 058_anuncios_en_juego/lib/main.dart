// Recipe: Game ads (demo simplificado de banner)
// https://docs.flutter.dev/cookbook/plugins/google-mobile-ads
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: GameAds()));
class GameAds extends StatelessWidget {
  const GameAds({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Game con ads')),
    body: Column(children: [
      Expanded(child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.sports_esports, size: 100, color: Colors.deepPurple),
        const SizedBox(height: 16),
        const Text('Game area', style: TextStyle(fontSize: 32)),
        const SizedBox(height: 24),
        FilledButton(onPressed: () {}, child: const Text('Jugar')),
      ]))),
      // Banner ad placeholder
      Container(height: 50, color: Colors.yellow[100],
        child: const Center(child: Text('[Banner Ad — google_mobile_ads]'))),
    ]),
  );
}
