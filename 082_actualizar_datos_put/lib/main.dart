// Recipe: Update data (PUT)
// https://docs.flutter.dev/cookbook/networking/update-data
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
Future<String> update(int id, String title) async {
  final r = await http.put(
    Uri.parse('https://jsonplaceholder.typicode.com/albums/$id'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'id': id, 'title': title}),
  );
  return (jsonDecode(r.body) as Map).toString();
}
void main() => runApp(MaterialApp(home: PutDemo()));
class PutDemo extends StatefulWidget {
  const PutDemo({super.key});
  @override
  State<PutDemo> createState() => _S();
}
class _S extends State<PutDemo> {
  Future<String>? _f;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('PUT')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      ElevatedButton(onPressed: () => setState(() => _f = update(1, 'Título actualizado')),
        child: const Text('PUT /albums/1')),
      const SizedBox(height: 16),
      if (_f != null) FutureBuilder<String>(future: _f, builder: (c, s) {
        if (!s.hasData) return const CircularProgressIndicator();
        return Text(s.data!);
      }),
    ])),
  );
}
