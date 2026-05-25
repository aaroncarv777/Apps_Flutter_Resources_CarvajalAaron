// Dart QS: Package constraint solver (best-practices publicando packages)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PkgDemo()));
class PkgDemo extends StatelessWidget {
  const PkgDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Package best practices')),
      body: ListView(padding: const EdgeInsets.all(16), children: const [
        Text('Buenas prácticas para publicar en pub.dev:', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        ListTile(leading: Icon(Icons.check), title: Text('Usa version constraints específicas: ^1.2.3')),
        ListTile(leading: Icon(Icons.check), title: Text('Documenta toda API pública con dartdoc')),
        ListTile(leading: Icon(Icons.check), title: Text('Incluye un README.md con ejemplos')),
        ListTile(leading: Icon(Icons.check), title: Text('Incluye CHANGELOG.md con semver')),
        ListTile(leading: Icon(Icons.check), title: Text('Provee /example folder')),
        ListTile(leading: Icon(Icons.check), title: Text('Mantén la lista de dependencias mínima')),
        ListTile(leading: Icon(Icons.check), title: Text('Corre dart analyze sin warnings')),
        ListTile(leading: Icon(Icons.check), title: Text('Cubre con tests >80% si es posible')),
      ]),
    );
  }
}
