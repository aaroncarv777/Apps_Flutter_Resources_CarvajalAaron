// Dart QS: Native Dart app
// https://github.com/dart-lang/samples/tree/main/native_app
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: NativeDemo()));
class NativeDemo extends StatelessWidget {
  const NativeDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Native Dart app')),
      body: const Padding(padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Dart puede compilarse a un binario nativo standalone:',
            style: TextStyle(fontSize: 18)),
          SizedBox(height: 16),
          Card(color: Colors.black, child: Padding(padding: EdgeInsets.all(12),
            child: Text(
              "\$ dart compile exe bin/my_app.dart\n"
              "Generated: bin/my_app.exe\n\n"
              "\$ ./my_app\n"
              "Hello from native Dart!",
              style: TextStyle(color: Colors.greenAccent, fontFamily: 'monospace'),
            ))),
          SizedBox(height: 16),
          Text('Ventajas:'),
          Text('• No requiere Dart runtime instalado'),
          Text('• Inicio ultra-rápido'),
          Text('• Ideal para CLIs y scripts de producción'),
        ])),
    );
  }
}
