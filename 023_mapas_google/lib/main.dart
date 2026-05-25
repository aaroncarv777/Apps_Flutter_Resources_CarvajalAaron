// Codelab: Adding Google Maps (demo simplificado sin API key)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: MapDemo()));
class MapDemo extends StatelessWidget {
  const MapDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Google Maps demo')),
      body: Stack(children: [
        // Mapa placeholder: cuadrícula imitando un mapa
        Container(color: Colors.green[50],
          child: CustomPaint(painter: _GridPainter(), child: const SizedBox.expand())),
        // Markers
        const Positioned(top: 200, left: 150, child: Icon(Icons.location_on, color: Colors.red, size: 40)),
        const Positioned(top: 350, left: 220, child: Icon(Icons.location_on, color: Colors.blue, size: 40)),
        Positioned(bottom: 24, left: 24, right: 24,
          child: Card(child: Padding(padding: const EdgeInsets.all(16),
            child: Column(children: const [
              Text('2 lugares cercanos', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Tap un marker para detalles'),
            ])))),
      ]),
    );
  }
}
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    final p = Paint()..color = Colors.green[200]!..strokeWidth = 0.5;
    for (var x = 0.0; x < s.width; x += 20) c.drawLine(Offset(x,0), Offset(x,s.height), p);
    for (var y = 0.0; y < s.height; y += 20) c.drawLine(Offset(0,y), Offset(s.width,y), p);
  }
  @override
  bool shouldRepaint(_) => false;
}
