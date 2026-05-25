// Dart QS: FFI - Foreign Function Interface (concepto)
// https://github.com/dart-lang/samples/tree/main/ffi
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FfiDemo()));
class FfiDemo extends StatelessWidget {
  const FfiDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dart FFI concept')),
      body: const Padding(padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('FFI permite llamar funciones de librerías C/C++ nativas desde Dart.',
            style: TextStyle(fontSize: 18)),
          SizedBox(height: 16),
          Text('Ejemplo conceptual:'),
          SizedBox(height: 8),
          Card(color: Colors.black, child: Padding(padding: EdgeInsets.all(12),
            child: Text(
              "import 'dart:ffi';\n\n"
              "typedef HelloC = Int32 Function();\n"
              "typedef HelloDart = int Function();\n\n"
              "final dylib = DynamicLibrary.open('hello.so');\n"
              "final hello = dylib.lookupFunction<HelloC, HelloDart>('hello');\n"
              "print(hello());",
              style: TextStyle(color: Colors.greenAccent, fontFamily: 'monospace', fontSize: 12),
            ))),
          SizedBox(height: 16),
          Text('Casos: criptografía, audio/video DSP, integrar SDKs C existentes.'),
        ])),
    );
  }
}
