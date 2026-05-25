// Recipe: Performance profiling integration test
// https://docs.flutter.dev/cookbook/testing/integration/profiling
//
// La app es simple: scroll una lista. El profiling se mide con un test
// integration que rastrea frame times.
//
// integration_test/perf_test.dart:
//   testWidgets('scroll perf', (t) async {
//     await binding.traceAction(() async {
//       await t.fling(find.byType(ListView), const Offset(0, -500), 10000);
//       await t.pumpAndSettle();
//     }, reportKey: 'scroll_summary');
//   });
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: PerfDemo()));
class PerfDemo extends StatelessWidget {
  const PerfDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Perf profiling demo')),
    body: ListView.builder(
      itemCount: 5000,
      itemBuilder: (c, i) => ListTile(
        leading: CircleAvatar(child: Text('$i')),
        title: Text('Item $i'),
        subtitle: const Text('Scrollea rápido para medir frame times'))),
  );
}
