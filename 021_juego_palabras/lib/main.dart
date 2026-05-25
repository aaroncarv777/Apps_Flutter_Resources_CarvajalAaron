// Codelab: Build a word puzzle (mini crossword)
// https://codelabs.developers.google.com/codelabs/flutter-word-puzzle
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PuzzlePage()));
class PuzzlePage extends StatefulWidget {
  const PuzzlePage({super.key});
  @override
  State<PuzzlePage> createState() => _PuzzlePageState();
}
class _PuzzlePageState extends State<PuzzlePage> {
  // Palabra: FLUTTER
  static const word = 'FLUTTER';
  final guesses = <String>['', '', '', '', '', '', ''];
  final _ctrl = TextEditingController();
  int idx = 0;
  void _check() {
    if (_ctrl.text.length != 1 || idx >= word.length) return;
    setState(() {
      guesses[idx] = _ctrl.text.toUpperCase();
      _ctrl.clear();
      idx++;
    });
  }
  @override
  Widget build(BuildContext context) {
    final won = guesses.join() == word;
    return Scaffold(
      appBar: AppBar(title: const Text('Word puzzle')),
      body: Padding(padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (var i = 0; i < word.length; i++)
              Container(width: 36, height: 48, margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(border: Border.all(width: 2),
                  color: guesses[i] == word[i] ? Colors.green[200] : null),
                child: Center(child: Text(guesses[i], style: const TextStyle(fontSize: 24)))),
          ]),
          const SizedBox(height: 24),
          if (won) const Text('¡Ganaste! 🎉', style: TextStyle(fontSize: 24))
          else Row(children: [
            Expanded(child: TextField(controller: _ctrl, maxLength: 1, textCapitalization: TextCapitalization.characters)),
            const SizedBox(width: 12),
            FilledButton(onPressed: _check, child: const Text('OK')),
          ]),
        ])),
    );
  }
}
