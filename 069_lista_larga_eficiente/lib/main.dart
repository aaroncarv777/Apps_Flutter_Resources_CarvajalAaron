// Recipe: Long lists con ListView.builder
// https://docs.flutter.dev/cookbook/lists/long-lists
import 'package:flutter/material.dart';
void main() {
  final items = List.generate(10000, (i) => 'Item número $i');
  runApp(MaterialApp(home: Scaffold(
    appBar: AppBar(title: const Text('10,000 items')),
    body: ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, i) => ListTile(title: Text(items[i])),
    ),
  )));
}
