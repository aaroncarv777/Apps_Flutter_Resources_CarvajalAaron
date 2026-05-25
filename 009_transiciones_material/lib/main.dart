// Codelab: Material Motion - transiciones pre-construidas
// https://codelabs.developers.google.com/codelabs/material-motion-flutter
import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: HomePage()));
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Material Motion')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        OpenContainer(
          transitionType: ContainerTransitionType.fadeThrough,
          openBuilder: (_, __) => const DetailPage(),
          closedBuilder: (_, action) => ListTile(
            leading: const Icon(Icons.image),
            title: const Text('Container Transform'),
            onTap: action,
          ),
        ),
      ]),
    );
  }
}
class DetailPage extends StatelessWidget {
  const DetailPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detalle')),
    body: const Center(child: Text('Container transition animation')));
}
