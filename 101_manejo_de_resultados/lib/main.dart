// Recipe: Result objects (error handling)
// https://docs.flutter.dev/app-architecture/design-patterns/result
//
// En vez de tirar excepciones, devolvemos un Result<T> sealed
// que el caller debe matchear con pattern matching.
import 'dart:math';
import 'package:flutter/material.dart';

sealed class Result<T> { const Result(); }
final class Ok<T> extends Result<T> { final T value; const Ok(this.value); }
final class Err<T> extends Result<T> { final String msg; const Err(this.msg); }

Future<Result<String>> loadUserName() async {
  await Future.delayed(const Duration(milliseconds: 500));
  return Random().nextBool() ? const Ok('Aaron') : const Err('Sin conexión');
}

void main() => runApp(const MaterialApp(home: ResultPage()));
class ResultPage extends StatefulWidget {
  const ResultPage({super.key});
  @override
  State<ResultPage> createState() => _S();
}
class _S extends State<ResultPage> {
  Result<String>? r;
  Future<void> _load() async {
    r = null; setState(() {});
    r = await loadUserName();
    setState(() {});
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Result pattern')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      FilledButton(onPressed: _load, child: const Text('Cargar (50/50)')),
      const SizedBox(height: 24),
      switch (r) {
        null => const Text('—'),
        Ok(:final value) => Text('✓ $value', style: const TextStyle(color: Colors.green, fontSize: 24)),
        Err(:final msg) => Text('✗ $msg', style: const TextStyle(color: Colors.red, fontSize: 24)),
      },
    ])),
  );
}
