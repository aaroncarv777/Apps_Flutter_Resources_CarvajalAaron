// Recipe: Drag UI element con long press
// https://docs.flutter.dev/cookbook/effects/drag-a-widget
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: DragDemo()));
class DragDemo extends StatefulWidget {
  const DragDemo({super.key});
  @override
  State<DragDemo> createState() => _DragDemoState();
}
class _DragDemoState extends State<DragDemo> {
  final items = ['🍎', '🍊', '🍇', '🍌'];
  String? target;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drag & drop')),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(16),
          child: Wrap(spacing: 12, children: [
            for (var item in items)
              LongPressDraggable<String>(
                data: item,
                feedback: Material(color: Colors.transparent,
                  child: Text(item, style: const TextStyle(fontSize: 60))),
                childWhenDragging: Opacity(opacity: 0.3, child: Text(item, style: const TextStyle(fontSize: 40))),
                child: Text(item, style: const TextStyle(fontSize: 40)),
              ),
          ])),
        const SizedBox(height: 32),
        DragTarget<String>(
          onAcceptWithDetails: (d) => setState(() => target = d.data),
          builder: (context, _, __) => Container(
            width: 200, height: 200,
            decoration: BoxDecoration(border: Border.all(width: 3, style: BorderStyle.solid)),
            child: Center(child: target == null
              ? const Text('Suelta aquí (long-press)')
              : Text(target!, style: const TextStyle(fontSize: 100)))),
        ),
      ]),
    );
  }
}
