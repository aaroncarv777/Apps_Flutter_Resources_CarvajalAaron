// Recipe: Floating app bar
// https://docs.flutter.dev/cookbook/lists/floating-app-bar
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(home: Scaffold(
  body: CustomScrollView(slivers: [
    const SliverAppBar(
      title: Text('Floating app bar'),
      floating: true, snap: true, expandedHeight: 200,
      flexibleSpace: FlexibleSpaceBar(background: FlutterLogo()),
    ),
    SliverList(delegate: SliverChildBuilderDelegate(
      (context, i) => ListTile(title: Text('Item $i')),
      childCount: 50,
    )),
  ]),
)));
