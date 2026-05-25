// Codelab: Firebase Auth UI (demo simplificado del flow)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: AuthPage()));
class AuthPage extends StatefulWidget {
  const AuthPage({super.key});
  @override
  State<AuthPage> createState() => _AuthPageState();
}
class _AuthPageState extends State<AuthPage> {
  String? user;
  @override
  Widget build(BuildContext context) {
    if (user != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Home')),
        body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('Hola $user', style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 16),
          OutlinedButton(onPressed: () => setState(() => user = null), child: const Text('Cerrar sesión')),
        ])),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Padding(padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.lock, size: 64),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => setState(() => user = 'usuario@ejemplo.com'),
            icon: const Icon(Icons.email),
            label: const Text('Sign in with Email')),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => setState(() => user = 'usuario.google'),
            icon: const Icon(Icons.g_mobiledata),
            label: const Text('Sign in with Google')),
        ])),
    );
  }
}
