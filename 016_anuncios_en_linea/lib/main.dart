// Codelab: AdMob banner + native inline ads (demo simplificado)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: TravelApp()));
class TravelApp extends StatelessWidget {
  const TravelApp({super.key});
  static const destinations = [
    ('Bali', '🌴'), ('París', '🗼'), ('Tokio', '⛩️'),
    ('Patagonia', '🏔️'), ('Marrakech', '🐪'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travel Booking')),
      body: ListView.builder(
        itemCount: destinations.length + 2,
        itemBuilder: (context, i) {
          if (i == 2) {
            return Container(
              height: 100, color: Colors.green[100], margin: const EdgeInsets.all(8),
              child: const Center(child: Text('[Native inline ad placeholder]')));
          }
          final idx = i > 2 ? i - 1 : i;
          if (idx >= destinations.length) return const SizedBox.shrink();
          final (name, emoji) = destinations[idx];
          return ListTile(leading: Text(emoji, style: const TextStyle(fontSize: 32)),
            title: Text(name), subtitle: const Text('Tap para reservar'));
        },
      ),
    );
  }
}
