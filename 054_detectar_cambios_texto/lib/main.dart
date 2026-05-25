// Recipe: Handle text field changes
// https://docs.flutter.dev/cookbook/forms/text-field-changes
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ChangesDemo()));
class ChangesDemo extends StatefulWidget {
  const ChangesDemo({super.key});
  @override
  State<ChangesDemo> createState() => _ChangesDemoState();
}
class _ChangesDemoState extends State<ChangesDemo> {
  String text = '';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Text field changes')),
    body: Padding(padding: const EdgeInsets.all(16),
      child: Column(children: [
        TextField(
          onChanged: (v) => setState(() => text = v),
          decoration: const InputDecoration(labelText: 'Escribe algo'),
        ),
        const SizedBox(height: 16),
        Text('Tienes ${text.length} caracteres'),
      ])),
  );
}
