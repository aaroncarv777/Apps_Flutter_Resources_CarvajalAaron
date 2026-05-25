// Recipe: Themes para compartir colores y fuentes
// https://docs.flutter.dev/cookbook/design/themes
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(
  theme: ThemeData(
    useMaterial3: true,
    colorSchemeSeed: Colors.deepPurple,
    textTheme: const TextTheme(
      headlineMedium: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -1),
      bodyLarge: TextStyle(fontSize: 16, height: 1.4),
    ),
  ),
  home: const ThemeDemo(),
));
class ThemeDemo extends StatelessWidget {
  const ThemeDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Themes')),
      body: Padding(padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Estilo desde theme', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 16),
          Text('Body text que hereda el theme.', style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          FilledButton(onPressed: () {}, child: const Text('FilledButton themed')),
        ])),
    );
  }
}
