// Recipe: Custom font (usando google_fonts para no requerir asset)
// https://docs.flutter.dev/cookbook/design/fonts
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
void main() => runApp(MaterialApp(
  theme: ThemeData(textTheme: GoogleFonts.lobsterTextTheme()),
  home: const FontDemo(),
));
class FontDemo extends StatelessWidget {
  const FontDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Custom font (Lobster)')),
    body: Padding(padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Lobster aplicado globalmente', style: Theme.of(context).textTheme.headlineLarge),
        const SizedBox(height: 16),
        Text('Otro estilo: Roboto Slab',
          style: GoogleFonts.robotoSlab(fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Pacifico', style: GoogleFonts.pacifico(fontSize: 28)),
      ])),
  );
}
