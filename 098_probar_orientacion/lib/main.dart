// Recipe: App orientation in widget tests
// https://docs.flutter.dev/cookbook/testing/widget/orientation
//
// testWidgets('responsive layout', (t) async {
//   await binding.setSurfaceSize(const Size(800, 400));
//   await t.pumpWidget(const MaterialApp(home: OrientApp()));
//   expect(find.byType(Row), findsOneWidget);
//   await binding.setSurfaceSize(const Size(400, 800));
//   await t.pumpAndSettle();
//   expect(find.byType(Column), findsOneWidget);
// });
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: OrientApp()));
class OrientApp extends StatelessWidget {
  const OrientApp({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Orientation test')),
    body: OrientationBuilder(builder: (c, o) => o == Orientation.portrait
      ? Column(children: const [
          Expanded(child: Card(child: Center(child: Text('A')))),
          Expanded(child: Card(child: Center(child: Text('B')))),
        ])
      : Row(children: const [
          Expanded(child: Card(child: Center(child: Text('A')))),
          Expanded(child: Card(child: Center(child: Text('B')))),
        ])),
  );
}
