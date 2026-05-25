// Recipe: Named routes
// https://docs.flutter.dev/cookbook/navigation/named-routes
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(
  initialRoute: '/',
  routes: {
    '/': (context) => const HomeR(),
    '/second': (context) => const SecondR(),
  },
));
class HomeR extends StatelessWidget {
  const HomeR({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Home')),
    body: Center(child: ElevatedButton(
      onPressed: () => Navigator.pushNamed(context, '/second'),
      child: const Text('Ir a /second'))),
  );
}
class SecondR extends StatelessWidget {
  const SecondR({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Second')),
    body: Center(child: ElevatedButton(
      onPressed: () => Navigator.pop(context),
      child: const Text('Pop'))),
  );
}
