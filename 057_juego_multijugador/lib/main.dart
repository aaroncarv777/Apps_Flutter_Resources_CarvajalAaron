// Recipe: Multiplayer game (demo simplificado de turn-based local)
// https://docs.flutter.dev/cookbook/games/firestore-multiplayer
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: TicTacToe()));
class TicTacToe extends StatefulWidget {
  const TicTacToe({super.key});
  @override
  State<TicTacToe> createState() => _TicTacToeState();
}
class _TicTacToeState extends State<TicTacToe> {
  final board = List.filled(9, '');
  String turn = 'X';
  void _tap(int i) {
    if (board[i].isNotEmpty) return;
    setState(() {
      board[i] = turn;
      turn = turn == 'X' ? 'O' : 'X';
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Turno: $turn')),
    body: GridView.builder(
      padding: const EdgeInsets.all(40),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
      itemCount: 9,
      itemBuilder: (context, i) => GestureDetector(
        onTap: () => _tap(i),
        child: Container(decoration: BoxDecoration(border: Border.all(width: 2)),
          child: Center(child: Text(board[i], style: const TextStyle(fontSize: 48)))),
      ),
    ),
  );
}
