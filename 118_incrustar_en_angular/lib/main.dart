// Quickstart: ng-flutter - Angular embedding (concepto)
// https://docs.flutter.dev/platform-integration/web/embedding-flutter-web
//
// Combina Flutter web con Angular: el componente Angular embebe la
// Flutter app y se comunica vía JS interop.
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: NgPage()));
class NgPage extends StatelessWidget {
  const NgPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('ng-flutter')),
    body: const Padding(padding: EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Embeber Flutter web dentro de un componente Angular.',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        SizedBox(height: 12),
        Text('1. En el componente Angular:'),
        Card(color: Colors.black87, child: Padding(padding: EdgeInsets.all(8),
          child: Text(
            "@Component({ selector: 'app-flutter',\n"
            "  template: '<div #host></div>' })\n"
            "class FlutterComp implements AfterViewInit {\n"
            "  @ViewChild('host') host!: ElementRef;\n"
            "  ngAfterViewInit() {\n"
            "    _flutter.loader.loadEntrypoint({\n"
            "      onEntrypointLoaded: (e) =>\n"
            "        e.initializeEngine({hostElement: this.host.nativeElement})\n"
            "          .then(a => a.runApp())\n"
            "    });\n"
            "  }\n"
            "}",
            style: TextStyle(color: Colors.greenAccent, fontFamily: 'monospace', fontSize: 10)))),
        SizedBox(height: 12),
        Text('2. Comunicación bidireccional via JS interop (package:js + dart:js_interop).'),
      ])),
  );
}
