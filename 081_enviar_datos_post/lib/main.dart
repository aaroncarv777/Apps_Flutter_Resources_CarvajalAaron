// Recipe: Send data POST
// https://docs.flutter.dev/cookbook/networking/send-data
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
Future<String> create(String title) async {
  final r = await http.post(
    Uri.parse('https://jsonplaceholder.typicode.com/albums'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'title': title}),
  );
  return (jsonDecode(r.body) as Map).toString();
}
void main() => runApp(MaterialApp(home: PostDemo()));
class PostDemo extends StatefulWidget {
  const PostDemo({super.key});
  @override
  State<PostDemo> createState() => _S();
}
class _S extends State<PostDemo> {
  final _c = TextEditingController(text: 'Mi nuevo álbum');
  Future<String>? _f;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('POST')),
    body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      TextField(controller: _c),
      ElevatedButton(onPressed: () => setState(() => _f = create(_c.text)),
        child: const Text('POST')),
      const SizedBox(height: 16),
      if (_f != null) FutureBuilder<String>(future: _f, builder: (c, s) {
        if (!s.hasData) return const CircularProgressIndicator();
        return Text(s.data!);
      }),
    ])),
  );
}
