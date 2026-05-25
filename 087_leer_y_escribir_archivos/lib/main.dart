// Recipe: Read/write files (demo simplificado, almacenamiento en memoria
// para evitar setup de path_provider en este recipe-only).
// https://docs.flutter.dev/cookbook/persistence/reading-writing-files
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FilesDemo()));
class FilesDemo extends StatefulWidget {
  const FilesDemo({super.key});
  @override
  State<FilesDemo> createState() => _FilesDemoState();
}
class _FilesDemoState extends State<FilesDemo> {
  String _saved = '';
  final _ctrl = TextEditingController();
  // En la versión real usarías: getApplicationDocumentsDirectory() + File().writeAsString()
  Future<void> _write(String s) async => setState(() => _saved = s);
  Future<String> _read() async => _saved;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Read/write files')),
    body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      TextField(controller: _ctrl, decoration: const InputDecoration(labelText: 'Contenido')),
      const SizedBox(height: 12),
      Row(children: [
        FilledButton(onPressed: () => _write(_ctrl.text), child: const Text('Write')),
        const SizedBox(width: 12),
        OutlinedButton(onPressed: () async {
          final v = await _read();
          if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Read: $v')));
        }, child: const Text('Read')),
      ]),
      const SizedBox(height: 24),
      Text('Contenido en disco (simulado): $_saved'),
    ])),
  );
}
