// Recipe: Make authenticated requests
// https://docs.flutter.dev/cookbook/networking/authenticated-requests
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
Future<int> fetchAuth() async {
  final r = await http.get(
    Uri.parse('https://httpbin.org/headers'),
    headers: {'Authorization': 'Bearer mi_token_secreto_123'},
  );
  return r.statusCode;
}
void main() => runApp(MaterialApp(home: Scaffold(
  appBar: AppBar(title: const Text('Auth request')),
  body: Center(child: FutureBuilder<int>(
    future: fetchAuth(),
    builder: (context, snap) {
      if (snap.hasError) return Text('Err: ${snap.error}');
      if (!snap.hasData) return const CircularProgressIndicator();
      return Text('Status: ${snap.data}, header Authorization enviado.');
    },
  )),
)));
