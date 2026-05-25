// Codelab: Records and Patterns en Dart 3
// https://codelabs.developers.google.com/codelabs/dart-patterns-records
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: HomePage()));

// Record: tipo de dato compuesto sin clase
(String, int) getUser() => ('Aaron', 22);

// Pattern matching con switch expressions
String describe(Object o) => switch (o) {
  int n when n < 0 => 'negativo',
  int n when n == 0 => 'cero',
  int n => 'positivo: $n',
  String s => 'texto: $s',
  List l => 'lista de ${l.length}',
  _ => 'desconocido',
};

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final (name, age) = getUser();
    return Scaffold(
      appBar: AppBar(title: const Text('Records & Patterns')),
      body: Padding(padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Record destructurado: $name, $age años', style: const TextStyle(fontSize: 18)),
          const Divider(),
          Text(describe(42)),
          Text(describe(-5)),
          Text(describe('hola')),
          Text(describe([1, 2, 3])),
        ]),
      ),
    );
  }
}
