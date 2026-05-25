// Recipe: Parse JSON in background con Isolate
// https://docs.flutter.dev/cookbook/networking/background-parsing
import 'dart:convert';
import 'dart:isolate';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Photo { final String title; Photo(this.title); }

List<Photo> _parse(String body) {
  final list = jsonDecode(body) as List;
  return list.map((j) => Photo(j['title'].toString())).toList();
}

Future<List<Photo>> fetchPhotos() async {
  final r = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/photos'));
  return Isolate.run(() => _parse(r.body));
}

void main() => runApp(MaterialApp(home: Scaffold(
  appBar: AppBar(title: const Text('Background parsing')),
  body: FutureBuilder<List<Photo>>(
    future: fetchPhotos(),
    builder: (c, s) {
      if (!s.hasData) return const Center(child: CircularProgressIndicator());
      return ListView.builder(itemCount: s.data!.length,
        itemBuilder: (c, i) => ListTile(title: Text(s.data![i].title)));
    },
  ),
)));
