// Recipe: Tap, drag and enter text in widget tests
// https://docs.flutter.dev/cookbook/testing/widget/tap-drag
//
// testWidgets('user actions', (t) async {
//   await t.pumpWidget(const MaterialApp(home: TapDragApp()));
//   await t.enterText(find.byType(TextField), 'Aaron');
//   await t.tap(find.byType(ElevatedButton));
//   await t.pump();
//   expect(find.text('Hola Aaron'), findsOneWidget);
//   await t.drag(find.byKey(const ValueKey('box')), const Offset(100, 0));
//   await t.pump();
// });
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: TapDragApp()));
class TapDragApp extends StatefulWidget {
  const TapDragApp({super.key});
  @override
  State<TapDragApp> createState() => _S();
}
class _S extends State<TapDragApp> {
  final _ctrl = TextEditingController();
  String greet = '';
  Offset off = Offset.zero;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Tap/drag/enterText')),
    body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      TextField(controller: _ctrl, decoration: const InputDecoration(labelText: 'Nombre')),
      ElevatedButton(
        onPressed: () => setState(() => greet = 'Hola ${_ctrl.text}'),
        child: const Text('Saludar')),
      const SizedBox(height: 16),
      Text(greet, style: const TextStyle(fontSize: 20)),
      const SizedBox(height: 16),
      Transform.translate(offset: off, child: GestureDetector(
        onPanUpdate: (d) => setState(() => off += d.delta),
        child: Container(key: const ValueKey('box'), width: 80, height: 80, color: Colors.purple))),
    ])),
  );
}
