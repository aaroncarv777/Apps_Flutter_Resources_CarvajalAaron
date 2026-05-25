// Recipe: WebSockets
// https://docs.flutter.dev/cookbook/networking/web-sockets
import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
void main() => runApp(const MaterialApp(home: WsDemo()));
class WsDemo extends StatefulWidget {
  const WsDemo({super.key});
  @override
  State<WsDemo> createState() => _WsDemoState();
}
class _WsDemoState extends State<WsDemo> {
  final channel = WebSocketChannel.connect(Uri.parse('wss://echo.websocket.events'));
  final _ctrl = TextEditingController();
  @override
  void dispose() { channel.sink.close(); _ctrl.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('WebSocket echo')),
    body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      Form(child: TextFormField(controller: _ctrl,
        decoration: const InputDecoration(labelText: 'Mensaje'))),
      const SizedBox(height: 16),
      StreamBuilder(
        stream: channel.stream,
        builder: (c, snap) => Text(snap.hasData ? 'Eco: ${snap.data}' : 'Esperando...'),
      ),
    ])),
    floatingActionButton: FloatingActionButton(
      onPressed: () => channel.sink.add(_ctrl.text),
      child: const Icon(Icons.send)),
  );
}
