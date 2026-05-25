// Quickstart: Form app
// https://docs.flutter.dev/cookbook/forms/validation
//
// Demuestra distintos tipos de inputs en un solo Form.
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FormApp()));
class FormApp extends StatefulWidget {
  const FormApp({super.key});
  @override
  State<FormApp> createState() => _S();
}
class _S extends State<FormApp> {
  final _key = GlobalKey<FormState>();
  String? country;
  double age = 25;
  bool agree = false;
  DateTime? birth;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Form app')),
    body: Form(key: _key, child: ListView(padding: const EdgeInsets.all(16), children: [
      TextFormField(decoration: const InputDecoration(labelText: 'Nombre'),
        validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null),
      const SizedBox(height: 16),
      DropdownButtonFormField<String>(
        decoration: const InputDecoration(labelText: 'País'),
        items: const [
          DropdownMenuItem(value: 'MX', child: Text('México')),
          DropdownMenuItem(value: 'US', child: Text('USA')),
          DropdownMenuItem(value: 'CA', child: Text('Canadá')),
        ],
        onChanged: (v) => setState(() => country = v)),
      const SizedBox(height: 16),
      Text('Edad: ${age.toInt()}'),
      Slider(value: age, min: 0, max: 100, onChanged: (v) => setState(() => age = v)),
      CheckboxListTile(value: agree, title: const Text('Acepto términos'),
        onChanged: (v) => setState(() => agree = v ?? false)),
      ListTile(title: Text(birth?.toString().substring(0,10) ?? 'Fecha de nacimiento'),
        trailing: const Icon(Icons.date_range),
        onTap: () async {
          final r = await showDatePicker(context: context,
            firstDate: DateTime(1900), lastDate: DateTime.now());
          if (r != null) setState(() => birth = r);
        }),
      const SizedBox(height: 24),
      FilledButton(
        onPressed: () { if (_key.currentState!.validate()) {} },
        child: const Text('Enviar')),
    ])),
  );
}
