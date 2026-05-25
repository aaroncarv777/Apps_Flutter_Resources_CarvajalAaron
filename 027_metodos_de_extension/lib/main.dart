// Dart QS: Extension methods
// https://github.com/dart-lang/samples/tree/main/extension_methods
import 'package:flutter/material.dart';

// Extension sobre String: agrega .reversed y .capitalized
extension StringExtras on String {
  String get reversedString => split('').reversed.join();
  String get capitalized => isEmpty ? this : '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
}

// Extension sobre int
extension IntExtras on int {
  bool get isEven2 => this % 2 == 0;
  String get ordinal {
    if (this % 100 >= 11 && this % 100 <= 13) return '${this}th';
    return switch (this % 10) {
      1 => '${this}st', 2 => '${this}nd', 3 => '${this}rd', _ => '${this}th',
    };
  }
}

void main() => runApp(const MaterialApp(home: ExtDemo()));
class ExtDemo extends StatelessWidget {
  const ExtDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Extension methods')),
      body: Padding(padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Sobre String:', style: TextStyle(fontWeight: FontWeight.bold)),
          Text("'flutter'.reversedString = ${'flutter'.reversedString}"),
          Text("'aaron'.capitalized = ${'aaron'.capitalized}"),
          const Divider(),
          const Text('Sobre int:', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('1.ordinal = ${1.ordinal}'),
          Text('22.ordinal = ${22.ordinal}'),
          Text('103.ordinal = ${103.ordinal}'),
          Text('42.isEven2 = ${42.isEven2}'),
        ])),
    );
  }
}
