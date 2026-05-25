// Codelab: Notifications with FCM (demo simplificado)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FcmDemo()));
class FcmDemo extends StatefulWidget {
  const FcmDemo({super.key});
  @override
  State<FcmDemo> createState() => _FcmDemoState();
}
class _FcmDemoState extends State<FcmDemo> {
  final notifications = <String>[];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FCM Notifications demo')),
      body: notifications.isEmpty
        ? const Center(child: Text('Sin notificaciones. Tap el botón para simular una.'))
        : ListView(children: [
            for (var n in notifications.reversed)
              Card(child: ListTile(
                leading: const Icon(Icons.notifications),
                title: Text(n),
                subtitle: Text(DateTime.now().toString().substring(11, 19)))),
          ]),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => notifications.add('Push #${notifications.length+1}: Hola Aaron!')),
        child: const Icon(Icons.notification_add)),
    );
  }
}
