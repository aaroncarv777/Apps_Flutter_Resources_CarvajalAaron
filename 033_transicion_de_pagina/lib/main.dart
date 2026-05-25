// Recipe: Animate page route transition
// https://docs.flutter.dev/cookbook/animation/page-route-animation
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: Page1()));
class Page1 extends StatelessWidget {
  const Page1({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 1')),
      body: Center(child: ElevatedButton(
        onPressed: () => Navigator.push(context, _createRoute()),
        child: const Text('Ir a Page 2'),
      )),
    );
  }
  Route _createRoute() {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => const Page2(),
      transitionsBuilder: (_, animation, __, child) {
        final tween = Tween(begin: const Offset(0, 1), end: Offset.zero)
          .chain(CurveTween(curve: Curves.easeInOut));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
class Page2 extends StatelessWidget {
  const Page2({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Page 2')),
    body: const Center(child: Text('Sube desde abajo')));
}
