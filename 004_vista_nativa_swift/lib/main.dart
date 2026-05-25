// Demo: Swift platform view concept
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PVDemo()));
class PVDemo extends StatelessWidget {
  const PVDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Swift Platform View')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Permite mostrar vistas nativas (UIViewController) dentro de tu app Flutter.',
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 16),
            Text('Casos de uso típicos:'),
            Text('• Mostrar un MKMapView de Apple Maps'),
            Text('• Reproductores nativos de video AVPlayer'),
            Text('• ARKit views'),
            Text('• WebKit WKWebView'),
            SizedBox(height: 16),
            Text('Se implementa con UiKitView en Dart y un FlutterPlatformView en Swift.'),
          ],
        ),
      ),
    );
  }
}
