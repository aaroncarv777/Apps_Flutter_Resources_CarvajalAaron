// Quickstart: AI todo list con Gemini (demo simplificado sin API key)
// https://docs.flutter.dev/data-and-backend/google-apis
//
// La versión real usa el package google_generative_ai con una API key.
// Aquí simulamos respuestas para que la app corra standalone.
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: AiTasks()));
class AiTasks extends StatefulWidget {
  const AiTasks({super.key});
  @override
  State<AiTasks> createState() => _S();
}
class _S extends State<AiTasks> {
  final _ctrl = TextEditingController(text: 'planear cumpleaños');
  final tasks = <String>[];
  bool loading = false;
  Future<List<String>> _fakeGemini(String prompt) async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      'Definir lista de invitados para $prompt',
      'Reservar lugar para $prompt',
      'Comprar pastel y bebidas',
      'Enviar invitaciones digitales',
      'Confirmar asistencia 2 días antes',
    ];
  }
  Future<void> _gen() async {
    setState(() { loading = true; tasks.clear(); });
    tasks.addAll(await _fakeGemini(_ctrl.text));
    setState(() => loading = false);
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('AI Tasks (Gemini)')),
    body: Column(children: [
      Padding(padding: const EdgeInsets.all(16),
        child: Row(children: [
          Expanded(child: TextField(controller: _ctrl,
            decoration: const InputDecoration(labelText: 'Objetivo'))),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: loading ? null : _gen,
            child: loading ? const SizedBox(width: 16, height: 16,
              child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Generar')),
        ])),
      Expanded(child: ListView(children: [
        for (var t in tasks) ListTile(leading: const Icon(Icons.check_box_outline_blank),
          title: Text(t)),
      ])),
    ]),
  );
}
