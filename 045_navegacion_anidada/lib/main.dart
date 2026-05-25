// Recipe: Nested navigation
// https://docs.flutter.dev/cookbook/effects/nested-nav
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: Root()));
class Root extends StatelessWidget {
  const Root({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Root')),
    body: Center(child: ElevatedButton(
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Nested())),
      child: const Text('Entrar a flujo anidado'))),
  );
}
class Nested extends StatelessWidget {
  const Nested({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flujo anidado'), automaticallyImplyLeading: false,
        leading: BackButton(onPressed: () => Navigator.pop(context))),
      body: Navigator(
        onGenerateRoute: (settings) => MaterialPageRoute(
          builder: (_) => const NestedStep1(),
          settings: settings,
        ),
      ),
    );
  }
}
class NestedStep1 extends StatelessWidget {
  const NestedStep1({super.key});
  @override
  Widget build(BuildContext context) => Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    const Text('Step 1 (nested)'),
    ElevatedButton(
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NestedStep2())),
      child: const Text('Next →')),
  ]));
}
class NestedStep2 extends StatelessWidget {
  const NestedStep2({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Step 2')),
    body: const Center(child: Text('Step 2 (nested)')),
  );
}
