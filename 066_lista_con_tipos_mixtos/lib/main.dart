// Recipe: Lists with different types of items
// https://docs.flutter.dev/cookbook/lists/mixed-list
import 'package:flutter/material.dart';

sealed class Item {}
class HeadingItem extends Item { final String h; HeadingItem(this.h); }
class MessageItem extends Item { final String body; MessageItem(this.body); }

void main() {
  final items = <Item>[
    HeadingItem('Mañana'),
    MessageItem('Reunión con cliente'),
    MessageItem('Café con Fer'),
    HeadingItem('Tarde'),
    MessageItem('Code review'),
    MessageItem('Gym'),
  ];
  runApp(MaterialApp(home: Scaffold(
    appBar: AppBar(title: const Text('Mixed list')),
    body: ListView.builder(itemCount: items.length, itemBuilder: (context, i) {
      final item = items[i];
      return switch (item) {
        HeadingItem(:final h) => ListTile(
          title: Text(h, style: Theme.of(context).textTheme.headlineSmall)),
        MessageItem(:final body) => ListTile(title: Text(body)),
      };
    }),
  )));
}
