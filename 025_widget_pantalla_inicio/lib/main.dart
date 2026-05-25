// Codelab: Home Screen Widget for iOS (concepto)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: HomePage()));
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen Widget')),
      body: Padding(padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Vista previa del widget:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Card(elevation: 4, child: Container(width: 160, height: 160,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(colors: [Colors.deepPurple, Colors.blue])),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Icon(Icons.bolt, color: Colors.white),
                Text('Mi App', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                Text('5 tareas pendientes', style: TextStyle(color: Colors.white70)),
              ]))),
          const SizedBox(height: 24),
          const Text('En iOS se implementa con WidgetKit (SwiftUI) + AppGroups para compartir datos.'),
          const Text('En Android se usa AppWidgetProvider + home_widget package.'),
        ])),
    );
  }
}
