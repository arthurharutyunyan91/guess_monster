import 'package:flutter/material.dart';
import '../model/difficulty_level.dart';
import '../model/guess_history.dart';

class HistoryList extends StatelessWidget {
  final List<GuessHistory> guessHistory;
  final DifficultyLevel difficultyLevel;

  const HistoryList({
    super.key,
    required this.guessHistory,
    required this.difficultyLevel,
  });

  @override
  Widget build(BuildContext context) {
    if (guessHistory.isEmpty) return Container();
    return SizedBox(
      height: MediaQuery.of(context).size.height - 400,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 20,
                  child: Text(
                    '',
                    style: TextStyle(color: Colors.white.withAlpha(150)),
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  width: 100,
                  color: Colors.grey.withAlpha(70),
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: Center(
                    child: Text(
                      'Guess',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Bangers-Regular',
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 4),
                Container(
                  width: 80,
                  color: Colors.grey.withAlpha(70),
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: Center(
                    child: Text(
                      'Match',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Bangers-Regular',
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 4),
                Container(
                  width: 80,
                  color: Colors.grey.withAlpha(70),
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: Center(
                    child: Text(
                      'Position',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Bangers-Regular',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: guessHistory.length,
              itemBuilder: (c, i) {
                final correctAnswer =
                    guessHistory[i].correctPositions ==
                    difficultyLevel.difficulty;
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 4, right: 12),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 20,
                          child: Text(
                            '${i + 1}',
                            style: TextStyle(
                              color: Colors.white.withAlpha(150),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          width: 100,
                          color:
                              correctAnswer
                                  ? Colors.green.withAlpha(70)
                                  : Colors.grey.withAlpha(70),
                          padding: EdgeInsets.symmetric(vertical: 2),
                          child: Center(
                            child: Text(
                              guessHistory[i].guess.join('  '),
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(width: 4),
                        Container(
                          width: 80,
                          color:
                              correctAnswer
                                  ? Colors.green.withAlpha(70)
                                  : Colors.grey.withAlpha(70),
                          padding: EdgeInsets.symmetric(vertical: 2),
                          child: Center(
                            child: Text(
                              '${guessHistory[i].matches}',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(width: 4),
                        Container(
                          width: 80,
                          color:
                              correctAnswer
                                  ? Colors.green.withAlpha(70)
                                  : Colors.grey.withAlpha(70),
                          padding: EdgeInsets.symmetric(vertical: 2),
                          child: Center(
                            child: Text(
                              '${guessHistory[i].correctPositions}',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
