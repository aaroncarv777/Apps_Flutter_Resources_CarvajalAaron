// Recipe: Find widgets in tests
// https://docs.flutter.dev/cookbook/testing/widget/finders
//
// Ejemplos de finders:
//   find.text('Hello')
//   find.byIcon(Icons.add)
//   find.byKey(const ValueKey('my-key'))
//   find.byWidgetPredicate((w) => w is Tooltip && w.message == 'foo')
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FindersDemo()));
class FindersDemo extends StatelessWidget {
  const FindersDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Finders demo')),
    body: Padding(padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Hello', key: ValueKey('hello-text')),
        const SizedBox(height: 16),
        Tooltip(message: 'Tip', child: IconButton(
          key: const ValueKey('add-btn'),
          icon: const Icon(Icons.add), onPressed: () {})),
        const SizedBox(height: 16),
        Card(child: ListTile(
          key: const ValueKey('tile-1'),
          title: const Text('Item 1'),
          subtitle: const Text('Encontrable por key o por texto'))),
      ])),
  );
}
