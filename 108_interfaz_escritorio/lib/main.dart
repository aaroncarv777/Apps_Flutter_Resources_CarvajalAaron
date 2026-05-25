// Quickstart: Desktop photo search UI
// https://docs.flutter.dev/platform-integration/desktop
//
// Demuestra layout adaptativo desktop: panel lateral + grid + detail.
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: DesktopPage()));
class DesktopPage extends StatefulWidget {
  const DesktopPage({super.key});
  @override
  State<DesktopPage> createState() => _S();
}
class _S extends State<DesktopPage> {
  int selected = 0;
  static const photos = ['🌅','🌄','🌃','🌆','🌇','🌉','🌁','🏙️','🌋','🏔️'];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Desktop photo search')),
    body: Row(children: [
      NavigationRail(
        selectedIndex: 0,
        labelType: NavigationRailLabelType.all,
        destinations: const [
          NavigationRailDestination(icon: Icon(Icons.photo), label: Text('Fotos')),
          NavigationRailDestination(icon: Icon(Icons.favorite), label: Text('Favs')),
          NavigationRailDestination(icon: Icon(Icons.settings), label: Text('Config')),
        ],
        onDestinationSelected: (_) {},
      ),
      const VerticalDivider(width: 1),
      Expanded(flex: 2, child: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
        itemCount: photos.length,
        itemBuilder: (c, i) => Card(child: InkWell(
          onTap: () => setState(() => selected = i),
          child: Center(child: Text(photos[i], style: const TextStyle(fontSize: 48)))))),
      ),
      const VerticalDivider(width: 1),
      Expanded(child: Padding(padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(photos[selected], style: const TextStyle(fontSize: 120)),
          const SizedBox(height: 16),
          Text('Foto #$selected', style: Theme.of(context).textTheme.headlineMedium),
          const Text('Detalles del item seleccionado.'),
        ]))),
    ]),
  );
}
