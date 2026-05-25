// Demo: Add-to-app concept
// https://github.com/flutter/samples/tree/main/add_to_app
//
// Embedding Flutter en apps nativas requiere setup en proyectos Android/iOS
// nativos. Esta app standalone explica el concepto.
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: HomePage()));
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add-to-app concept')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add-to-app permite embeber Flutter en apps Android/iOS existentes.',
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 16),
            Text('Pasos:'),
            Text('1. Crea un módulo: flutter create -t module my_module'),
            Text('2. En Android: añade el módulo a settings.gradle.'),
            Text('3. En iOS: añade vía CocoaPods o Framework.'),
            Text('4. Lanza FlutterEngine + FlutterActivity/ViewController.'),
            SizedBox(height: 16),
            Text('Ver docs: docs.flutter.dev/add-to-app'),
          ],
        ),
      ),
    );
  }
}
