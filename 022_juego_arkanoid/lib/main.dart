// Codelab: Intro to Flame - Brick breaker (versión simplificada sin Flame)
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
void main() => runApp(const MaterialApp(home: GamePage()));
class GamePage extends StatefulWidget {
  const GamePage({super.key});
  @override
  State<GamePage> createState() => _GamePageState();
}
class _GamePageState extends State<GamePage> with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  Offset ball = const Offset(150, 200);
  Offset vel = const Offset(2, 2);
  double paddleX = 100;
  final bricks = <Rect>[];
  @override
  void initState() {
    super.initState();
    for (var r = 0; r < 3; r++) {
      for (var c = 0; c < 6; c++) {
        bricks.add(Rect.fromLTWH(10 + c*50.0, 20 + r*25.0, 45, 20));
      }
    }
    _ticker = createTicker((_) => setState(() {
      ball = ball + vel;
      if (ball.dx < 0 || ball.dx > 300) vel = Offset(-vel.dx, vel.dy);
      if (ball.dy < 0) vel = Offset(vel.dx, -vel.dy);
      bricks.removeWhere((b) {
        if (b.contains(ball)) { vel = Offset(vel.dx, -vel.dy); return true; }
        return false;
      });
    }))..start();
  }
  @override
  void dispose() { _ticker.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bricks: ${bricks.length}')),
      body: GestureDetector(
        onHorizontalDragUpdate: (d) => setState(() => paddleX = (paddleX + d.delta.dx).clamp(0.0, 240.0)),
        child: SizedBox(width: 300, height: 400, child: CustomPaint(
          painter: _GamePainter(ball, bricks, paddleX))),
      ),
    );
  }
}
class _GamePainter extends CustomPainter {
  final Offset ball;
  final List<Rect> bricks;
  final double paddleX;
  _GamePainter(this.ball, this.bricks, this.paddleX);
  @override
  void paint(Canvas c, Size s) {
    final p = Paint();
    p.color = Colors.indigo;
    for (var b in bricks) c.drawRect(b, p);
    p.color = Colors.red;
    c.drawCircle(ball, 8, p);
    p.color = Colors.black;
    c.drawRect(Rect.fromLTWH(paddleX, 380, 60, 8), p);
  }
  @override
  bool shouldRepaint(_) => true;
}
