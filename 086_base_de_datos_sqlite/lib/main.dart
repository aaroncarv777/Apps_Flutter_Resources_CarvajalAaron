// Recipe: SQLite (demo en memoria, sin sqflite externo)
// https://docs.flutter.dev/cookbook/persistence/sqlite
import 'package:flutter/material.dart';

class Dog { final int id; final String name; final int age;
  Dog(this.id, this.name, this.age); }

// "Tabla" en memoria que imita SQLite
class _DB {
  final _rows = <Dog>[];
  int _next = 1;
  Future<void> insert(String name, int age) async {
    _rows.add(Dog(_next++, name, age));
  }
  Future<List<Dog>> all() async => List.unmodifiable(_rows);
  Future<void> delete(int id) async => _rows.removeWhere((d) => d.id == id);
}

void main() => runApp(const MaterialApp(home: SqlPage()));
class SqlPage extends StatefulWidget {
  const SqlPage({super.key});
  @override
  State<SqlPage> createState() => _SqlPageState();
}
class _SqlPageState extends State<SqlPage> {
  final db = _DB();
  List<Dog> dogs = [];
  @override
  void initState() { super.initState(); _seed(); }
  Future<void> _seed() async {
    await db.insert('Fido', 3);
    await db.insert('Luna', 5);
    await _refresh();
  }
  Future<void> _refresh() async {
    final result = await db.all();
    setState(() => dogs = result);
  }
  Future<void> _add() async {
    await db.insert('Perro ${dogs.length + 1}', dogs.length + 1);
    dogs = await db.all();
    setState(() {});
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('SQLite (in-memory)')),
    body: ListView(children: [
      for (var d in dogs) ListTile(
        title: Text('${d.name} (${d.age} años)'),
        trailing: IconButton(icon: const Icon(Icons.delete),
          onPressed: () async { await db.delete(d.id); dogs = await db.all(); setState(() {}); }),
      ),
    ]),
    floatingActionButton: FloatingActionButton(onPressed: _add, child: const Icon(Icons.add)),
  );
}
