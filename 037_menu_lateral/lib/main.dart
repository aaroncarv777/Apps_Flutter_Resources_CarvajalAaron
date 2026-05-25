// Recipe: Drawer
// https://docs.flutter.dev/cookbook/design/drawer
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: DrawerDemo()));
class DrawerDemo extends StatelessWidget {
  const DrawerDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Drawer demo')),
    drawer: Drawer(child: ListView(padding: EdgeInsets.zero, children: const [
      DrawerHeader(decoration: BoxDecoration(color: Colors.blue),
        child: Text('Menú', style: TextStyle(color: Colors.white, fontSize: 24))),
      ListTile(leading: Icon(Icons.home), title: Text('Home')),
      ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
      ListTile(leading: Icon(Icons.info), title: Text('About')),
    ])),
    body: const Center(child: Text('Desliza desde el borde izquierdo')),
  );
}
