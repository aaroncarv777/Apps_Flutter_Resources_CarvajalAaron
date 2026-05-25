// Workshop: 'Your first Flutter app' - versión instructor-led
// https://www.youtube.com/watch?v=8sAyPDLorek
import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Scaffold(
      appBar: AppBar(title: const Text('Random Name')),
      body: const Center(child: RandomName()),
    ));
  }
}
class RandomName extends StatefulWidget {
  const RandomName({super.key});
  @override
  State<RandomName> createState() => _RandomNameState();
}
class _RandomNameState extends State<RandomName> {
  var pair = WordPair.random();
  @override
  Widget build(BuildContext context) {
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(pair.asPascalCase, style: const TextStyle(fontSize: 32)),
      const SizedBox(height: 24),
      ElevatedButton(
        onPressed: () => setState(() => pair = WordPair.random()),
        child: const Text('Next'),
      ),
    ]);
  }
}
