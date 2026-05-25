// Recipe: Build a form with validation
// https://docs.flutter.dev/cookbook/forms/validation
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FormDemo()));
class FormDemo extends StatefulWidget {
  const FormDemo({super.key});
  @override
  State<FormDemo> createState() => _FormDemoState();
}
class _FormDemoState extends State<FormDemo> {
  final _key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Form validation')),
    body: Padding(padding: const EdgeInsets.all(16),
      child: Form(key: _key, child: Column(children: [
        TextFormField(
          decoration: const InputDecoration(labelText: 'Nombre'),
          validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {
            if (_key.currentState!.validate()) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Procesando...')));
            }
          },
          child: const Text('Submit')),
      ]))),
  );
}
