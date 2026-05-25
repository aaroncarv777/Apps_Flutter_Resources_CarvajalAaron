// Recipe: SnackBar
// https://docs.flutter.dev/cookbook/design/snackbars
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SnackDemo()));
class SnackDemo extends StatelessWidget {
  const SnackDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('SnackBar')),
    body: Center(child: ElevatedButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: const Text('Hola Aaron, este es un SnackBar'),
          action: SnackBarAction(label: 'OK', onPressed: () {}),
        ));
      },
      child: const Text('Mostrar SnackBar'))),
  );
}
