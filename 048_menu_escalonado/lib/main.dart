// Recipe: Staggered menu animation
// https://docs.flutter.dev/cookbook/effects/staggered-menu-animation
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: StaggeredMenu()));
class StaggeredMenu extends StatefulWidget {
  const StaggeredMenu({super.key});
  @override
  State<StaggeredMenu> createState() => _StaggeredMenuState();
}
class _StaggeredMenuState extends State<StaggeredMenu> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..forward();
  static const items = ['Home', 'Profile', 'Settings', 'Help', 'About'];
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staggered menu')),
      body: Padding(padding: const EdgeInsets.all(24),
        child: Column(children: [
          for (var i = 0; i < items.length; i++)
            AnimatedBuilder(animation: _c, builder: (context, _) {
              final start = i / items.length * 0.7;
              final t = Interval(start, start + 0.5, curve: Curves.easeOut).transform(_c.value);
              return Opacity(opacity: t, child: Transform.translate(
                offset: Offset(0, 30 * (1 - t)),
                child: Card(child: ListTile(
                  leading: const Icon(Icons.arrow_right),
                  title: Text(items[i]))),
              ));
            }),
        ])),
      floatingActionButton: FloatingActionButton(
        onPressed: () { _c.reset(); _c.forward(); },
        child: const Icon(Icons.replay)),
    );
  }
}
