import 'package:flutter/material.dart';

import '../models/game_model.dart';

class GameController extends ChangeNotifier {
  final GameModel model;
  GameController(this.model);

  List<String?> get board => model.board;
  String get current => model.current;
  String? get winner => model.winner;
  bool get isDraw => model.isDraw;
  List<int> get winningIndices => model.winningIndices;
  Map<String, int> get scores => model.scores;

  void makeMove(int idx) {
    if (model.board[idx] != null || model.winner != null) return;
    model.board[idx] = model.current;
    model.history.add(idx);
    _checkWinOrDraw();
    if (model.winner == null && !model.isDraw) {
      model.current = model.current == 'X' ? 'O' : 'X';
    }
    notifyListeners();
  }

  void _checkWinOrDraw() {
    const List<List<int>> lines = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (final line in lines) {
      final a = model.board[line[0]];
      if (a != null && a == model.board[line[1]] && a == model.board[line[2]]) {
        model.winner = a;
        model.winningIndices = line;
        model.scores[a] = (model.scores[a] ?? 0) + 1;
        return;
      }
    }
    if (!model.board.contains(null)) {
      model.isDraw = true;
    }
  }

  void restart({bool clearScores = false}) {
    for (var i = 0; i < 9; i++) model.board[i] = null;
    model.current = 'X';
    model.winner = null;
    model.isDraw = false;
    model.winningIndices = [];
    model.history.clear();
    if (clearScores) model.scores = {'X': 0, 'O': 0};
    notifyListeners();
  }

  void undo() {
    if (model.history.isEmpty || model.winner != null) return;
    final last = model.history.removeLast();
    model.board[last] = null;
    model.current = model.current == 'X' ? 'O' : 'X';
    notifyListeners();
  }
}
