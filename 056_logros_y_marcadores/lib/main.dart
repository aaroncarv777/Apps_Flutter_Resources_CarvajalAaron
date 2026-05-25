// Recipe: Achievements y leaderboards (demo simplificado)
// https://docs.flutter.dev/cookbook/games/achievements-leaderboard
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: AchPage()));
class AchPage extends StatefulWidget {
  const AchPage({super.key});
  @override
  State<AchPage> createState() => _AchPageState();
}
class _AchPageState extends State<AchPage> {
  int score = 0;
  final unlocked = <String>{};
  static const goals = {100: 'Principiante', 500: 'Intermedio', 1000: 'Pro'};
  void _addScore() {
    setState(() {
      score += 50;
      for (final g in goals.entries) {
        if (score >= g.key) unlocked.add(g.value);
      }
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Score: $score')),
    body: Column(children: [
      Padding(padding: const EdgeInsets.all(16),
        child: FilledButton(onPressed: _addScore, child: const Text('Sumar 50 pts'))),
      const Divider(),
      const Padding(padding: EdgeInsets.all(8),
        child: Text('Achievements desbloqueados:', style: TextStyle(fontWeight: FontWeight.bold))),
      Expanded(child: ListView(children: [
        for (final g in goals.entries)
          ListTile(
            leading: Icon(unlocked.contains(g.value) ? Icons.emoji_events : Icons.lock,
              color: unlocked.contains(g.value) ? Colors.amber : Colors.grey),
            title: Text(g.value),
            subtitle: Text('${g.key} puntos'),
          ),
      ])),
    ]),
  );
}
