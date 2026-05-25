// Codelab: MDC-102 Material Structure and Layout
// https://codelabs.developers.google.com/codelabs/mdc-102-flutter
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: HomePage()));
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        title: const Text('SHRINE'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.tune), onPressed: () {}),
        ],
      ),
      body: GridView.count(crossAxisCount: 2, padding: const EdgeInsets.all(16),
        childAspectRatio: 8/9, children: [
          for (var i = 0; i < 6; i++)
            Card(child: Padding(padding: const EdgeInsets.all(8),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: Container(color: Colors.grey[300])),
                const SizedBox(height: 8),
                Text('Item $i'),
                const Text('\$10.00'),
              ]))),
        ]),
    );
  }
}
