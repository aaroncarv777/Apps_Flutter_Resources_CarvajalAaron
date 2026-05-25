// Recipe: Export fonts from a package (concepto)
// https://docs.flutter.dev/cookbook/design/package-fonts
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FontPkgDemo()));
class FontPkgDemo extends StatelessWidget {
  const FontPkgDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Package fonts')),
    body: const Padding(padding: EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Para exportar fuentes desde un package:', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        Text('1. En el package, en pubspec.yaml:'),
        Card(color: Colors.black87, child: Padding(padding: EdgeInsets.all(8),
          child: Text(
            "flutter:\n"
            "  fonts:\n"
            "    - family: MiFuente\n"
            "      fonts:\n"
            "        - asset: fonts/MiFuente.ttf",
            style: TextStyle(color: Colors.greenAccent, fontFamily: 'monospace')))),
        SizedBox(height: 16),
        Text('2. La app consumidora la usa como:'),
        Card(color: Colors.black87, child: Padding(padding: EdgeInsets.all(8),
          child: Text(
            "TextStyle(fontFamily: 'MiFuente',\n"
            "  package: 'mi_package_fuentes')",
            style: TextStyle(color: Colors.greenAccent, fontFamily: 'monospace')))),
      ])),
  );
}
