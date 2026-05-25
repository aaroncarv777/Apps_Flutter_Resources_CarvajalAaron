// Recipe: Delete data
// https://docs.flutter.dev/cookbook/networking/delete-data
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
Future<int> delete(int id) async {
  final r = await http.delete(Uri.parse('https://jsonplaceholder.typicode.com/albums/$id'));
  return r.statusCode;
}
void main() => runApp(MaterialApp(home: DelDemo()));
class DelDemo extends StatefulWidget {
  const DelDemo({super.key});
  @override
  State<DelDemo> createState() => _S();
}
class _S extends State<DelDemo> {
  Future<int>? _f;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('DELETE')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      ElevatedButton(onPressed: () => setState(() => _f = delete(1)),
        child: const Text('DELETE /albums/1')),
      const SizedBox(height: 16),
      if (_f != null) FutureBuilder<int>(future: _f, builder: (c, s) {
        if (!s.hasData) return const CircularProgressIndicator();
        return Text('Status: ${s.data}');
      }),
    ])),
  );
}
