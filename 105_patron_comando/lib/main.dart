// Recipe: Command pattern
// https://docs.flutter.dev/app-architecture/design-patterns/command
//
// Command encapsula: estado de ejecución (running/done/error) +
// el resultado. La UI consume `command.running`, `command.result`, etc.
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Command<T> extends ChangeNotifier {
  final Future<T> Function() action;
  bool running = false;
  T? result;
  Object? error;
  Command(this.action);
  Future<void> execute() async {
    running = true; result = null; error = null; notifyListeners();
    try { result = await action(); }
    catch (e) { error = e; }
    running = false; notifyListeners();
  }
}

void main() => runApp(const MaterialApp(home: CmdPage()));
class CmdPage extends StatefulWidget {
  const CmdPage({super.key});
  @override
  State<CmdPage> createState() => _S();
}
class _S extends State<CmdPage> {
  late final cmd = Command<String>(() async {
    await Future.delayed(const Duration(seconds: 1));
    return 'Datos cargados a las ${DateTime.now().toIso8601String().substring(11, 19)}';
  });
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Command pattern')),
    body: ListenableBuilder(listenable: cmd, builder: (c, _) {
      return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        FilledButton(
          onPressed: cmd.running ? null : cmd.execute,
          child: cmd.running ? const CircularProgressIndicator() : const Text('Ejecutar')),
        const SizedBox(height: 24),
        if (cmd.result != null) Text(cmd.result!),
        if (cmd.error != null) Text('Err: ${cmd.error}', style: const TextStyle(color: Colors.red)),
      ]));
    }),
  );
}
