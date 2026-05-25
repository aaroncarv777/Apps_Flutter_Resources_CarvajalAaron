// Recipe: Write widget tests
// https://docs.flutter.dev/cookbook/testing/widget/introduction
//
// test/widget_test.dart:
//   testWidgets('toggles message', (t) async {
//     await t.pumpWidget(const MaterialApp(home: HelloApp()));
//     expect(find.text('Hello'), findsOneWidget);
//     await t.tap(find.byType(ElevatedButton));
//     await t.pump();
//     expect(find.text('Adiós'), findsOneWidget);
//   });
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: HelloApp()));
class HelloApp extends StatefulWidget {
  const HelloApp({super.key});
  @override
  State<HelloApp> createState() => _HelloAppState();
}
class _HelloAppState extends State<HelloApp> {
  bool hello = true;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Widget tests target')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(hello ? 'Hello' : 'Adiós', style: const TextStyle(fontSize: 32)),
      ElevatedButton(
        onPressed: () => setState(() => hello = !hello),
        child: const Text('Toggle')),
    ])),
  );
}
