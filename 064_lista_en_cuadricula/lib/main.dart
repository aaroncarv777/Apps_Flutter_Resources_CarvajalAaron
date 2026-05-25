// Recipe: Grid lists
// https://docs.flutter.dev/cookbook/lists/grid-lists
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(home: Scaffold(
  appBar: AppBar(title: const Text('GridView')),
  body: GridView.count(crossAxisCount: 2, padding: const EdgeInsets.all(8),
    crossAxisSpacing: 8, mainAxisSpacing: 8,
    children: [
      for (var i = 1; i <= 8; i++)
        Container(color: Colors.teal[(i*100) % 800],
          child: Center(child: Text('$i', style: const TextStyle(color: Colors.white, fontSize: 32)))),
    ]),
)));
