// Recipe: Report errors to a service (demo simplificado sin Sentry)
// https://docs.flutter.dev/cookbook/maintenance/error-reporting
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

final reportedErrors = <String>[];

void main() {
  // En producción esto enviaría a Sentry/Crashlytics/etc.
  FlutterError.onError = (details) {
    reportedErrors.add(details.exceptionAsString());
  };
  PlatformDispatcher.instance.onError = (e, st) {
    reportedErrors.add(e.toString());
    return true;
  };
  runApp(const MaterialApp(home: ErrDemo()));
}

class ErrDemo extends StatefulWidget {
  const ErrDemo({super.key});
  @override
  State<ErrDemo> createState() => _ErrDemoState();
}
class _ErrDemoState extends State<ErrDemo> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Error reporting')),
    body: Column(children: [
      Padding(padding: const EdgeInsets.all(16),
        child: FilledButton(
          onPressed: () {
            try {
              throw Exception('Error simulado #${reportedErrors.length + 1}');
            } catch (e, st) {
              FlutterError.reportError(FlutterErrorDetails(exception: e, stack: st));
              setState(() {});
            }
          },
          child: const Text('Generar error'))),
      const Divider(),
      const Text('Errores reportados:', style: TextStyle(fontWeight: FontWeight.bold)),
      Expanded(child: ListView(children: [
        for (var e in reportedErrors) ListTile(leading: const Icon(Icons.bug_report), title: Text(e)),
      ])),
    ]),
  );
}
