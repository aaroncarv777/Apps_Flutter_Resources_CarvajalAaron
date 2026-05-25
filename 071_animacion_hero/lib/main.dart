// Recipe: Hero animations
// https://docs.flutter.dev/cookbook/navigation/hero-animations
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: HeroOrigin()));
class HeroOrigin extends StatelessWidget {
  const HeroOrigin({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Hero - origen')),
    body: GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HeroDest())),
      child: const Hero(tag: 'logo', child: FlutterLogo(size: 100)),
    ),
  );
}
class HeroDest extends StatelessWidget {
  const HeroDest({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Hero - destino')),
    body: const Center(child: Hero(tag: 'logo', child: FlutterLogo(size: 300))),
  );
}
