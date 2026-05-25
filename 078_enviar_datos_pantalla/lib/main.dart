// Recipe: Send data to a new screen
// https://docs.flutter.dev/cookbook/navigation/passing-data
import 'package:flutter/material.dart';
class Todo { final String title, desc; Todo(this.title, this.desc); }
void main() {
  final todos = List.generate(20, (i) => Todo('Todo $i', 'Descripción del todo $i'));
  runApp(MaterialApp(home: Scaffold(
    appBar: AppBar(title: const Text('Todos')),
    body: ListView.builder(itemCount: todos.length, itemBuilder: (context, i) {
      return ListTile(
        title: Text(todos[i].title),
        onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => Detail(todo: todos[i]))),
      );
    }),
  )));
}
class Detail extends StatelessWidget {
  final Todo todo;
  const Detail({super.key, required this.todo});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(todo.title)),
    body: Padding(padding: const EdgeInsets.all(16), child: Text(todo.desc)),
  );
}
