// Codelab: MDC-101 Material Components Basics
// https://codelabs.developers.google.com/codelabs/mdc-101-flutter
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: LoginPage()));
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const SizedBox(height: 80),
            const Text('Shrine', style: TextStyle(fontSize: 32), textAlign: TextAlign.center),
            const SizedBox(height: 40),
            const TextField(decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Username')),
            const SizedBox(height: 12),
            const TextField(obscureText: true, decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Password')),
            const SizedBox(height: 24),
            Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              TextButton(onPressed: () {}, child: const Text('CANCEL')),
              const SizedBox(width: 12),
              ElevatedButton(onPressed: () {}, child: const Text('NEXT')),
            ]),
          ]),
        ),
      ),
    );
  }
}
