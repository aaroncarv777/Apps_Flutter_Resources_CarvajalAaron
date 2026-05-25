// Codelab oficial: Your first Flutter app
// https://codelabs.developers.google.com/codelabs/flutter-codelab-first
import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: MaterialApp(
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepOrange),
        home: const Home(),
      ),
    );
  }
}
class AppState extends ChangeNotifier {
  var current = WordPair.random();
  final favorites = <WordPair>[];
  void next() { current = WordPair.random(); notifyListeners(); }
  void toggleFav() {
    if (favorites.contains(current)) { favorites.remove(current); }
    else { favorites.add(current); }
    notifyListeners();
  }
}
class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final isFav = state.favorites.contains(state.current);
    return Scaffold(
      appBar: AppBar(title: const Text('Namer')),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Card(color: Theme.of(context).colorScheme.primary,
          child: Padding(padding: const EdgeInsets.all(20),
            child: Text(state.current.asLowerCase, style: const TextStyle(fontSize: 32, color: Colors.white)))),
        const SizedBox(height: 16),
        Row(mainAxisSize: MainAxisSize.min, children: [
          ElevatedButton.icon(
            onPressed: state.toggleFav,
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            label: const Text('Like')),
          const SizedBox(width: 12),
          ElevatedButton(onPressed: state.next, child: const Text('Next')),
        ]),
        const SizedBox(height: 24),
        Text('Favoritos: ${state.favorites.length}'),
      ])),
    );
  }
}
