// Recipe: Tabs
// https://docs.flutter.dev/cookbook/design/tabs
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(home: DefaultTabController(
  length: 3,
  child: Scaffold(
    appBar: AppBar(title: const Text('Tabs'), bottom: const TabBar(tabs: [
      Tab(icon: Icon(Icons.directions_car)),
      Tab(icon: Icon(Icons.directions_transit)),
      Tab(icon: Icon(Icons.directions_bike)),
    ])),
    body: const TabBarView(children: [
      Center(child: Icon(Icons.directions_car, size: 100)),
      Center(child: Icon(Icons.directions_transit, size: 100)),
      Center(child: Icon(Icons.directions_bike, size: 100)),
    ]),
  ))));
