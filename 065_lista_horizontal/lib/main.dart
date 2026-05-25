// Recipe: Horizontal list
// https://docs.flutter.dev/cookbook/lists/horizontal-list
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(home: Scaffold(
  appBar: AppBar(title: const Text('Horizontal list')),
  body: Container(margin: const EdgeInsets.symmetric(vertical: 20), height: 200,
    child: ListView(scrollDirection: Axis.horizontal, children: [
      Container(width: 160, color: Colors.red),
      Container(width: 160, color: Colors.blue),
      Container(width: 160, color: Colors.green),
      Container(width: 160, color: Colors.yellow),
      Container(width: 160, color: Colors.orange),
    ])),
)));
