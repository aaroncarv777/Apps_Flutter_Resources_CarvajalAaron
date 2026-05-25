// Recipe: Handle scrolling in widget tests
// https://docs.flutter.dev/cookbook/testing/widget/scrolling
//
// testWidgets('scroll', (t) async {
//   await t.pumpWidget(MyApp());
//   await t.scrollUntilVisible(find.text('Item 50'), 500);
//   expect(find.text('Item 50'), findsOneWidget);
// });
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ScrollDemo()));
class ScrollDemo extends StatelessWidget {
  const ScrollDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Scrolling test target')),
    body: ListView.builder(itemCount: 100,
      itemBuilder: (c, i) => ListTile(
        key: ValueKey('item-$i'),
        title: Text('Item $i'))),
  );
}
