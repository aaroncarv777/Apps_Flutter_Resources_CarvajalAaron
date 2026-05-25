// Recipe: Android app links (concepto)
// https://docs.flutter.dev/cookbook/navigation/set-up-app-links
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: AppLinksDemo()));
class AppLinksDemo extends StatelessWidget {
  const AppLinksDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Android app links')),
    body: const Padding(padding: EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Permite abrir tu app cuando el usuario tap un link https://tudominio.com/...',
          style: TextStyle(fontSize: 16)),
        SizedBox(height: 16),
        Text('Pasos:', style: TextStyle(fontWeight: FontWeight.bold)),
        Text('1. Agrega intent-filter con autoVerify=true en AndroidManifest'),
        Text('2. Publica .well-known/assetlinks.json en tu dominio'),
        Text('3. Usa go_router o el package app_links para procesar el deep link'),
        Text('4. Configura un GoRouter routeInformationProvider para escucharlos'),
      ])),
  );
}
