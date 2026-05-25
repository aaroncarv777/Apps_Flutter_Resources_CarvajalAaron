// Recipe: Basic list
// https://docs.flutter.dev/cookbook/lists/basic-list
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(home: Scaffold(
  appBar: AppBar(title: const Text('Basic list')),
  body: ListView(children: const [
    ListTile(leading: Icon(Icons.map), title: Text('Mapa')),
    ListTile(leading: Icon(Icons.photo_album), title: Text('Álbum')),
    ListTile(leading: Icon(Icons.phone), title: Text('Teléfono')),
  ]),
)));
