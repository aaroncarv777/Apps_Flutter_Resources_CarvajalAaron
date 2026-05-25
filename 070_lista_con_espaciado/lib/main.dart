// Recipe: Lists with spaced items
// https://docs.flutter.dev/cookbook/lists/spaced-items
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(home: Scaffold(
  appBar: AppBar(title: const Text('Spaced lists')),
  body: ListView.separated(
    itemCount: 20,
    separatorBuilder: (_, __) => const SizedBox(height: 12),
    itemBuilder: (context, i) => Container(
      color: Colors.teal[100],
      padding: const EdgeInsets.all(16),
      child: Text('Item $i'),
    ),
  ),
)));
