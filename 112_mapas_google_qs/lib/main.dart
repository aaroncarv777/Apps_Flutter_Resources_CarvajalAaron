// Quickstart: Google Maps plugin (demo simplificado)
// https://docs.flutter.dev/cookbook/plugins/google-maps
//
// La versión real requiere google_maps_flutter + API key.
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: MapsQs()));
class MapsQs extends StatelessWidget {
  const MapsQs({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Google Maps QS')),
    body: Stack(children: [
      // Mapa placeholder
      Container(decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.green[100]!, Colors.blue[100]!],
          begin: Alignment.topLeft, end: Alignment.bottomRight))),
      // Marker estilo Google Maps
      const Center(child: Icon(Icons.location_on, size: 60, color: Colors.red)),
      const Positioned(top: 100, left: 50,
        child: Icon(Icons.location_on, size: 40, color: Colors.blue)),
      Positioned(bottom: 16, left: 16, right: 16,
        child: Card(child: Padding(padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
            Text('Mérida, Yucatán', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('20.9674°N, 89.5926°W'),
            SizedBox(height: 8),
            Text('Real: google_maps_flutter + API key en AndroidManifest/Info.plist'),
          ])))),
    ]),
  );
}
