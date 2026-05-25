// Recipe: App architecture - SQL persistent storage
// https://docs.flutter.dev/app-architecture/design-patterns/sql
//
// Patrón: Repository -> DataSource -> SQL DB. La UI nunca toca SQL directo.
// Aquí simulamos la DB en memoria para mantener el demo runnable.
import 'package:flutter/material.dart';

class Todo { final int id; String title; bool done;
  Todo(this.id, this.title, this.done); }

// DataSource: encapsula SQL real (acá in-memory)
class TodoSqlDataSource {
  final _rows = <Todo>[];
  int _id = 0;
  Future<List<Todo>> findAll() async => List.from(_rows);
  Future<void> insert(String title) async => _rows.add(Todo(++_id, title, false));
  Future<void> updateDone(int id, bool done) async {
    _rows.firstWhere((t) => t.id == id).done = done;
  }
}

// Repository: capa que la UI consume
class TodoRepository {
  final TodoSqlDataSource ds;
  TodoRepository(this.ds);
  Future<List<Todo>> all() => ds.findAll();
  Future<void> add(String t) => ds.insert(t);
  Future<void> toggle(int id, bool v) => ds.updateDone(id, v);
}

final repo = TodoRepository(TodoSqlDataSource());

void main() => runApp(const MaterialApp(home: ArchPage()));
class ArchPage extends StatefulWidget {
  const ArchPage({super.key});
  @override
  State<ArchPage> createState() => _ArchPageState();
}
class _ArchPageState extends State<ArchPage> {
  List<Todo> items = [];
  @override
  void initState() { super.initState(); _refresh(); }
  Future<void> _refresh() async { items = await repo.all(); setState(() {}); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Arch: SQL repo')),
    body: ListView(children: [
      for (var t in items) CheckboxListTile(
        title: Text(t.title), value: t.done,
        onChanged: (v) async { await repo.toggle(t.id, v ?? false); _refresh(); }),
    ]),
    floatingActionButton: FloatingActionButton(
      onPressed: () async { await repo.add('Todo ${items.length + 1}'); _refresh(); },
      child: const Icon(Icons.add)),
  );
}
