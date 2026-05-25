// Recipe: iOS universal links (concepto)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: UniLinks()));
class UniLinks extends StatelessWidget {
  const UniLinks({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('iOS universal links')),
    body: const Padding(padding: EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('iOS universal links abren tu app cuando el usuario tap https://tudominio.com/...',
          style: TextStyle(fontSize: 16)),
        SizedBox(height: 16),
        Text('Pasos:', style: TextStyle(fontWeight: FontWeight.bold)),
        Text('1. Habilita Associated Domains en Xcode'),
        Text('2. Agrega applinks:tudominio.com'),
        Text('3. Publica .well-known/apple-app-site-association en tu dominio'),
        Text('4. Maneja los links en SceneDelegate o con FlutterLink'),
      ])),
  );
}
