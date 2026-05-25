// Recipe: Arguments to named routes
// https://docs.flutter.dev/cookbook/navigation/navigate-with-arguments
import 'package:flutter/material.dart';
class Args { final String title, msg; Args(this.title, this.msg); }
void main() => runApp(MaterialApp(
  home: const HomeA(),
  onGenerateRoute: (s) {
    if (s.name == '/extract') {
      final a = s.arguments as Args;
      return MaterialPageRoute(builder: (_) => ExtractRoute(args: a));
    }
    return null;
  },
));
class HomeA extends StatelessWidget {
  const HomeA({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Home')),
    body: Center(child: ElevatedButton(
      onPressed: () => Navigator.pushNamed(context, '/extract',
        arguments: Args('Hola', 'Mensaje desde home')),
      child: const Text('Enviar args'))),
  );
}
class ExtractRoute extends StatelessWidget {
  final Args args;
  const ExtractRoute({super.key, required this.args});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(args.title)),
    body: Center(child: Text(args.msg)),
  );
}
