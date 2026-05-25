// Recipe: Network image
// https://docs.flutter.dev/cookbook/images/network-image
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: NetImg()));
class NetImg extends StatelessWidget {
  const NetImg({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Network image')),
    body: Center(child: Image.network('https://picsum.photos/300?image=42')),
  );
}
