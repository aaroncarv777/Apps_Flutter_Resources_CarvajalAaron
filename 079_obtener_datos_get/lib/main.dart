// Recipe: Fetch data from the internet
// https://docs.flutter.dev/cookbook/networking/fetch-data
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
Future<String> fetchTitle() async {
  final r = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/albums/1'));
  return (jsonDecode(r.body) as Map)['title'].toString();
}
void main() => runApp(MaterialApp(home: Scaffold(
  appBar: AppBar(title: const Text('Fetch data')),
  body: Center(child: FutureBuilder<String>(
    future: fetchTitle(),
    builder: (context, snap) {
      if (snap.hasError) return Text('Error: ${snap.error}');
      if (!snap.hasData) return const CircularProgressIndicator();
      return Text(snap.data!);
    },
  )),
)));
