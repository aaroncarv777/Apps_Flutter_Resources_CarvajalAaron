// Quickstart: Asset transformation
// https://docs.flutter.dev/ui/assets/asset-transformation
//
// Permite que un programa procese assets en build time:
//   flutter:
//     assets:
//       - path: assets/image.svg
//         transformers:
//           - package: vector_graphics_compiler
//
// Aquí mostramos un demo de cómo se vería el output post-transform.
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: AssetTransform()));
class AssetTransform extends StatelessWidget {
  const AssetTransform({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Asset transformation')),
    body: const Padding(padding: EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Asset transformation procesa tus assets durante el build.',
          style: TextStyle(fontSize: 16)),
        SizedBox(height: 16),
        Text('Casos típicos:', style: TextStyle(fontWeight: FontWeight.bold)),
        Text('• Compilar SVG → formato vector_graphics (más eficiente)'),
        Text('• Comprimir imágenes raster'),
        Text('• Generar variantes (@2x, @3x)'),
        Text('• Procesar shaders (.frag)'),
        SizedBox(height: 16),
        Card(color: Colors.black87, child: Padding(padding: EdgeInsets.all(12),
          child: Text(
            "flutter:\n"
            "  assets:\n"
            "    - path: assets/logo.svg\n"
            "      transformers:\n"
            "        - package: vector_graphics_compiler",
            style: TextStyle(color: Colors.greenAccent, fontFamily: 'monospace')))),
      ])),
  );
}
