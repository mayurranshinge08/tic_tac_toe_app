class GameModel {
  final List<String?> board = List<String?>.filled(9, null);
  String current = 'X';
  String? winner;
  bool isDraw = false;
  List<int> winningIndices = [];
  Map<String, int> scores = {'X': 0, 'O': 0};
  final List<int> history = [];
}
