import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/game_controller.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic Tac Toe'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => game.restart(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Current: ${game.current}',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            Expanded(child: _BoardGrid()),
            const SizedBox(height: 20),
            if (game.winner != null)
              Text(
                'Winner: ${game.winner}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              )
            else if (game.isDraw)
              const Text(
                'Draw!',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => game.restart(clearScores: false),
              child: const Text('Restart'),
            ),
          ],
        ),
      ),
    );
  }
}

class _BoardGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameController>();
    return AspectRatio(
      aspectRatio: 1,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemCount: 9,
        itemBuilder: (context, idx) {
          final val = game.board[idx];
          final isWinningCell =
              game.winningIndices.contains(idx) && game.winner != null;
          return GestureDetector(
            onTap: () => context.read<GameController>().makeMove(idx),
            child: Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isWinningCell
                    ? Colors.amberAccent
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  val ?? '',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: val == 'X' ? Colors.indigo : Colors.deepOrange,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
