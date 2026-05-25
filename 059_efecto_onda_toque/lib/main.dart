// Recipe: Material touch ripples
// https://docs.flutter.dev/cookbook/gestures/ripples
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: RipplesDemo()));
class RipplesDemo extends StatelessWidget {
  const RipplesDemo({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('InkWell ripples')),
    body: Center(child: Material(
      color: Colors.amber,
      child: InkWell(
        onTap: () {},
        splashColor: Colors.red,
        child: const SizedBox(width: 200, height: 100,
          child: Center(child: Text('Tap me'))),
      ),
    )),
  );
}
