// Dart QS: Server-side Dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ServerDemo()));
class ServerDemo extends StatelessWidget {
  const ServerDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Server-side Dart')),
      body: const Padding(padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Dart en el servidor con shelf:', style: TextStyle(fontSize: 18)),
          SizedBox(height: 16),
          Card(color: Colors.black, child: Padding(padding: EdgeInsets.all(12),
            child: Text(
              "import 'package:shelf/shelf.dart';\n"
              "import 'package:shelf/shelf_io.dart' as io;\n\n"
              "Response handler(Request req) =>\n"
              "  Response.ok('Hola desde Dart server!');\n\n"
              "void main() async {\n"
              "  final server = await io.serve(handler, 'localhost', 8080);\n"
              "  print('Listening on \${server.address}:\${server.port}');\n"
              "}",
              style: TextStyle(color: Colors.greenAccent, fontFamily: 'monospace', fontSize: 11),
            ))),
        ])),
    );
  }
}
