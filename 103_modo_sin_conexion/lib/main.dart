// Recipe: Offline-first architecture
// https://docs.flutter.dev/app-architecture/design-patterns/offline-first
//
// Patrón: el repository lee/escribe SIEMPRE a una cache local;
// el sync con el server es async y eventual.
import 'package:flutter/material.dart';

class Note { final int id; final String text;
  Note(this.id, this.text); }

class LocalCache {
  final notes = <Note>[Note(1, 'Comprar leche'), Note(2, 'Llamar a Fer')];
  Future<List<Note>> all() async => List.from(notes);
  Future<void> add(Note n) async => notes.add(n);
  bool synced = true;
}

class RemoteApi {
  bool online = false;
  Future<void> push(List<Note> notes) async {
    await Future.delayed(const Duration(seconds: 1));
    if (!online) throw 'offline';
  }
}

final cache = LocalCache();
final api = RemoteApi();

void main() => runApp(const MaterialApp(home: OfflinePage()));
class OfflinePage extends StatefulWidget {
  const OfflinePage({super.key});
  @override
  State<OfflinePage> createState() => _S();
}
class _S extends State<OfflinePage> {
  Future<void> _sync() async {
    try {
      await api.push(cache.notes);
      setState(() => cache.synced = true);
    } catch (_) {
      setState(() => cache.synced = false);
    }
  }
  Future<void> _add() async {
    await cache.add(Note(cache.notes.length + 1, 'Nota ${cache.notes.length + 1}'));
    setState(() => cache.synced = false);
    _sync();
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Offline-first'),
      actions: [
        Padding(padding: const EdgeInsets.all(16),
          child: Icon(cache.synced ? Icons.cloud_done : Icons.cloud_off)),
        Switch(value: api.online, onChanged: (v) {
          setState(() => api.online = v); _sync();
        }),
      ]),
    body: ListView(children: [
      for (var n in cache.notes) ListTile(leading: Text('${n.id}'), title: Text(n.text)),
    ]),
    floatingActionButton: FloatingActionButton(onPressed: _add, child: const Icon(Icons.add)),
  );
}
