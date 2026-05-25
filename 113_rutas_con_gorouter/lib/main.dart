// Quickstart: go_router navigation
// https://docs.flutter.dev/ui/navigation
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (c, s) => const HomeQs()),
    GoRoute(path: '/details/:id', builder: (c, s) =>
      DetailQs(id: s.pathParameters['id'] ?? '?')),
  ],
);

void main() => runApp(MaterialApp.router(routerConfig: _router));

class HomeQs extends StatelessWidget {
  const HomeQs({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('go_router home')),
    body: ListView(children: [
      for (var i = 1; i <= 5; i++) ListTile(
        title: Text('Detail $i'),
        onTap: () => context.go('/details/$i')),
    ]),
  );
}
class DetailQs extends StatelessWidget {
  final String id;
  const DetailQs({super.key, required this.id});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Detail $id')),
    body: Center(child: ElevatedButton(
      onPressed: () => context.go('/'), child: const Text('← Volver'))),
  );
}
