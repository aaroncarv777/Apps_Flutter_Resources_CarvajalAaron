// Recipe: Update UI based on orientation
// https://docs.flutter.dev/cookbook/design/orientation
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: OrientDemo()));
class OrientDemo extends StatelessWidget {
  const OrientDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Orientation responsive')),
    body: OrientationBuilder(builder: (context, orientation) {
      return GridView.count(
        crossAxisCount: orientation == Orientation.portrait ? 2 : 3,
        children: List.generate(12, (i) => Card(child: Center(child: Text('$i')))),
      );
    }),
  );
}
