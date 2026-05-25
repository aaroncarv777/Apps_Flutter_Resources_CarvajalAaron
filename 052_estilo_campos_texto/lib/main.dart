// Recipe: Create and style a text field
// https://docs.flutter.dev/cookbook/forms/text-input
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: StyleDemo()));
class StyleDemo extends StatelessWidget {
  const StyleDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Styled text field')),
    body: const Padding(padding: EdgeInsets.all(16),
      child: Column(children: [
        TextField(decoration: InputDecoration(
          icon: Icon(Icons.person), labelText: 'Nombre', hintText: 'Aaron')),
        SizedBox(height: 16),
        TextField(decoration: InputDecoration(
          border: OutlineInputBorder(),
          prefixIcon: Icon(Icons.email),
          labelText: 'Correo', helperText: 'ejemplo@dominio.com')),
        SizedBox(height: 16),
        TextField(obscureText: true, decoration: InputDecoration(
          border: OutlineInputBorder(),
          prefixIcon: Icon(Icons.lock),
          suffixIcon: Icon(Icons.visibility),
          labelText: 'Password')),
      ])),
  );
}
