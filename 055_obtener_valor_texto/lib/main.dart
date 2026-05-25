// Recipe: Retrieve the value of a text field
// https://docs.flutter.dev/cookbook/forms/retrieve-input
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: RetrieveDemo()));
class RetrieveDemo extends StatefulWidget {
  const RetrieveDemo({super.key});
  @override
  State<RetrieveDemo> createState() => _RetrieveDemoState();
}
class _RetrieveDemoState extends State<RetrieveDemo> {
  final _ctrl = TextEditingController();
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Retrieve input')),
    body: Padding(padding: const EdgeInsets.all(16),
      child: TextField(controller: _ctrl, decoration: const InputDecoration(labelText: 'Tu nombre'))),
    floatingActionButton: FloatingActionButton(
      onPressed: () => showDialog(context: context, builder: (_) =>
        AlertDialog(content: Text(_ctrl.text))),
      child: const Icon(Icons.text_fields)),
  );
}
