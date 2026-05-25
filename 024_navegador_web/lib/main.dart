// Codelab: Adding WebView (demo simplificado)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: WebViewDemo()));
class WebViewDemo extends StatelessWidget {
  const WebViewDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('webview_flutter demo'),
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: () {})],
      ),
      body: Column(children: [
        Container(padding: const EdgeInsets.all(8), color: Colors.grey[200],
          child: Row(children: [
            const Icon(Icons.lock, size: 16),
            const SizedBox(width: 8),
            const Expanded(child: Text('https://flutter.dev')),
          ])),
        Expanded(child: Container(color: Colors.white,
          padding: const EdgeInsets.all(24),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('[WebView placeholder]', style: TextStyle(color: Colors.grey)),
            SizedBox(height: 16),
            Text('Flutter', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Build apps for any screen.'),
            SizedBox(height: 24),
            Text('Para usar WebView real:'),
            Text('1. Añade webview_flutter: ^4.x a pubspec'),
            Text('2. WebViewController().loadRequest(Uri.parse(url))'),
            Text('3. Renderiza con WebViewWidget(controller: ctrl)'),
          ]))),
      ]),
    );
  }
}
