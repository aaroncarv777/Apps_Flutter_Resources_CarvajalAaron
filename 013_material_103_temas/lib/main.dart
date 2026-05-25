// Codelab: MDC-103 Material Theming
// https://codelabs.developers.google.com/codelabs/mdc-103-flutter
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(
  theme: ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFEDBD0)),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontFamily: 'serif', fontSize: 28, letterSpacing: 2),
      bodyLarge: TextStyle(fontSize: 16),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(shape: const BeveledRectangleBorder()),
    ),
  ),
  home: const ThemedPage(),
));
class ThemedPage extends StatelessWidget {
  const ThemedPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SHRINE')),
      body: Padding(padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Welcome', style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: 8),
          const Text('Brand customizado: color, shape, elevation, typography'),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: () {}, child: const Text('Beveled shape')),
        ])),
    );
  }
}
