// Codelab: Get to know Firebase for Flutter (demo simplificado de RSVP/chat)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: RsvpPage()));
class RsvpPage extends StatefulWidget {
  const RsvpPage({super.key});
  @override
  State<RsvpPage> createState() => _RsvpPageState();
}
class _RsvpPageState extends State<RsvpPage> {
  int attendees = 12;
  final messages = <(String, String)>[('Aaron', '¡Ahí estaré!'), ('María', '¿A qué hora?')];
  final _ctrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('RSVP — $attendees confirmados')),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(16),
          child: Row(children: [
            const Expanded(child: Text('¿Asistirás al evento?')),
            FilledButton(onPressed: () => setState(() => attendees++), child: const Text('Sí')),
          ])),
        const Divider(),
        Expanded(child: ListView(children: [
          for (var (user, msg) in messages)
            ListTile(leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(user), subtitle: Text(msg)),
        ])),
        Padding(padding: const EdgeInsets.all(8),
          child: Row(children: [
            Expanded(child: TextField(controller: _ctrl, decoration: const InputDecoration(hintText: 'Mensaje'))),
            IconButton(icon: const Icon(Icons.send), onPressed: () {
              if (_ctrl.text.isEmpty) return;
              setState(() { messages.add(('Tú', _ctrl.text)); _ctrl.clear(); });
            }),
          ])),
      ]),
    );
  }
}
