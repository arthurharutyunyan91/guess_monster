class GuessHistory {
  final List<int?> guess;
  final int matches;
  final int correctPositions;

  GuessHistory({
    required this.guess,
    required this.matches,
    required this.correctPositions,
  });
}