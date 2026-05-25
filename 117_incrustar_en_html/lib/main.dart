// Quickstart: Web element embedding (concepto)
// https://docs.flutter.dev/platform-integration/web/embedding-flutter-web
//
// Permite embeber tu Flutter web app en un <div> de cualquier sitio
// HTML/JS existente, en vez de tomar toda la página.
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: EmbedPage()));
class EmbedPage extends StatelessWidget {
  const EmbedPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Web element embedding')),
    body: const Padding(padding: EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Embed Flutter web en un <div> existente:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        Card(color: Colors.black87, child: Padding(padding: EdgeInsets.all(12),
          child: Text(
            "<body>\n"
            "  <h1>Mi sitio</h1>\n"
            "  <div id='flutter-host'></div>\n"
            "  <script>\n"
            "    _flutter.loader.loadEntrypoint({\n"
            "      onEntrypointLoaded: async (engine) => {\n"
            "        const app = await engine.initializeEngine({\n"
            "          hostElement: document.getElementById('flutter-host')\n"
            "        });\n"
            "        await app.runApp();\n"
            "      }\n"
            "    });\n"
            "  </script>\n"
            "</body>",
            style: TextStyle(color: Colors.greenAccent, fontFamily: 'monospace', fontSize: 11)))),
        SizedBox(height: 16),
        Text('Usa hostElement en initializeEngine para indicar dónde renderizar.'),
      ])),
  );
}
