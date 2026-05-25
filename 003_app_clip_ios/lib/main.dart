// Demo: iOS App Clip concept
// https://github.com/flutter/samples/tree/main/ios_app_clip
//
// Un App Clip es una versión liviana (<10MB) de tu app iOS que se abre
// rápido vía NFC, QR, link, etc.
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ClipDemo()));
class ClipDemo extends StatelessWidget {
  const ClipDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('iOS App Clip')),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.qr_code_scanner, size: 120, color: Colors.blue),
          const SizedBox(height: 24),
          const Text('Versión liviana de tu app', style: TextStyle(fontSize: 22)),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Los App Clips permiten al usuario probar funcionalidad clave sin instalar la app completa. Se invocan por QR, NFC o links.',
              textAlign: TextAlign.center),
          ),
          FilledButton(onPressed: () {}, child: const Text('Acción rápida')),
        ]),
      ),
    );
  }
}
