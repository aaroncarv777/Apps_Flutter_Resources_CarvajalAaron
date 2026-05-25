// Recipe: Return data from a screen
// https://docs.flutter.dev/cookbook/navigation/returning-data
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: HomeRet()));
class HomeRet extends StatelessWidget {
  const HomeRet({super.key});
  Future<void> _go(BuildContext context) async {
    final r = await Navigator.push<String>(context,
      MaterialPageRoute(builder: (_) => const Choice()));
    if (context.mounted && r != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Elegiste: $r')));
    }
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Pick a choice')),
    body: Center(child: ElevatedButton(onPressed: () => _go(context), child: const Text('Elegir'))),
  );
}
class Choice extends StatelessWidget {
  const Choice({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Elige')),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      ElevatedButton(onPressed: () => Navigator.pop(context, '🐶'), child: const Text('Perro')),
      ElevatedButton(onPressed: () => Navigator.pop(context, '🐱'), child: const Text('Gato')),
    ])),
  );
}
