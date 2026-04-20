import 'dart:math';
import 'package:flutter/material.dart';
import '../model/difficulty_level.dart';
import '../model/guess_history.dart';
import '../widget/history_list.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_svg/svg.dart';

class NumberGuessGame extends StatefulWidget {
  final DifficultyLevel difficultyLevel;

  const NumberGuessGame({super.key, required this.difficultyLevel});

  @override
  _NumberGuessGameState createState() => _NumberGuessGameState();
}

class _NumberGuessGameState extends State<NumberGuessGame> {
  List<int> computerNumber = [];
  List<int?> playerGuess = [];
  List<Offset> positions = [];
  Map<int, Offset> currentPositions = {};
  int filledSlots = 0;
  int maxSlots = 0;
  List<GuessHistory> guessHistory = [];
  List<int> currentMatches = [];
  bool checkInProgress = false;
  bool correctAnswer = false;

  @override
  void initState() {
    super.initState();
    generateComputerNumber();
    resetGuess();
    maxSlots = widget.difficultyLevel.difficulty;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    setupInitialPositions();
  }

  void generateComputerNumber() {
    Random random = Random();
    Set<int> uniqueNumbers = {};
    while (uniqueNumbers.length < widget.difficultyLevel.difficulty) {
      uniqueNumbers.add(random.nextInt(10));
    }
    computerNumber = uniqueNumbers.toList();
  }

  void setupInitialPositions() {
    double screenWidth = MediaQuery.of(context).size.width;
    double startX = (screenWidth - (5 * 60) + 10) / 2;
    positions = List.generate(
      10,
      (index) => Offset(
        startX + (index % 5) * 60,
        MediaQuery.of(context).size.height - 160 + (index ~/ 5) * 60,
      ),
    );
    currentPositions = {for (int i = 0; i < 10; i++) i: positions[i]};
  }

  void selectNumber(int number) {
    if (filledSlots < maxSlots && !playerGuess.contains(number)) {
      setState(() {
        // Find first empty slot
        int firstEmptySlot = playerGuess.indexOf(null);
        if (firstEmptySlot != -1) {
          playerGuess[firstEmptySlot] = number;

          // Calculate new position
          double screenWidth = MediaQuery.of(context).size.width;
          double totalWidth = maxSlots * 60 - 10;
          double startX = (screenWidth - totalWidth) / 2;
          currentPositions[number] = Offset(startX + firstEmptySlot * 60, 120);

          filledSlots++;
        }
      });

      if (filledSlots == maxSlots) {
        setState(() {
          checkInProgress = true;
        });
        Future.delayed(Duration(milliseconds: 500), checkGuess);
      }
    }
  }

  void deselectNumber(int number) {
    int index = playerGuess.indexOf(number);
    if (index != -1) {
      setState(() {
        playerGuess[index] = null;
        currentPositions[number] = positions[number];
        filledSlots--;
      });
    }
  }

  void checkGuess() {
    int totalMatches = 0;
    int correctPositionMatches = 0;

    for (int i = 0; i < maxSlots; i++) {
      if (computerNumber.contains(playerGuess[i])) {
        totalMatches++;
      }
      if (computerNumber[i] == playerGuess[i]) {
        correctPositionMatches++;
      }
    }

    setState(() {
      currentMatches = [totalMatches, correctPositionMatches];
    });

    if (correctPositionMatches == widget.difficultyLevel.difficulty) {
      setState(() {
        correctAnswer = true;
      });
    }

    Future.delayed(Duration(seconds: 2), () {
      guessHistory.add(
        GuessHistory(
          guess: playerGuess,
          matches: totalMatches,
          correctPositions: correctPositionMatches,
        ),
      );
      resetGame();
    });
    if (correctAnswer) {
      Future.delayed(Duration(seconds: 3), () => showSuccessDialog());
    }
  }

  resetGame() {
    setState(() {
      filledSlots = 0;
      resetGuess();
      for (int i = 0; i < 10; i++) {
        currentPositions[i] = positions[i];
      }
      currentMatches = [];
      setState(() {
        checkInProgress = false;
      });
    });
  }

  resetGuess() {
    playerGuess = List.generate(widget.difficultyLevel.difficulty, (i) => null);
  }

  showSuccessDialog() {
    showDialog(
      barrierColor: Color(0xFF0E0E0E).withAlpha(220),
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.transparent,
          alignment: Alignment(0, -0.2),
          contentPadding: EdgeInsets.zero,
          content: Container(
            width: 200,
            height: 500,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(right: 6),
                          child: SvgPicture.asset(
                            height: 200,
                            'assets/images/cup.svg',
                          ),
                        ),
                        SizedBox(height: 120),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                            Navigator.of(context).pop();
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder:
                                    (c) => NumberGuessGame(
                                      difficultyLevel: widget.difficultyLevel,
                                    ),
                              ),
                            );
                          },
                          child: Container(
                            alignment: Alignment.center,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xff01A092),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Text(
                              'GUESS AGAIN',
                              style: TextStyle(
                                fontSize: 24,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Bangers-Regular',
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 24),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                            Navigator.of(context).pop();
                          },
                          behavior: HitTestBehavior.translucent,
                          child: Container(
                            alignment: Alignment.center,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.transparent,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.home, color: Colors.white),
                                SizedBox(width: 8),
                                Text(
                                  'HOME',
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Colors.white,
                                    fontFamily: 'Bangers-Regular',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double totalWidth = maxSlots * 60 - 10;
    double startX = (screenWidth - totalWidth) / 2;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/background.png',
            fit: BoxFit.fill,
            height: double.infinity,
            width: double.infinity,
          ),
          Positioned(
            top: 50,
            left: 8,
            child: SizedBox(
              width: screenWidth,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () => Navigator.pop(context),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: Color(0xff01A092),
                        size: 24,
                      ),
                    ),
                  ),
                  Text(
                    widget.difficultyLevel.label,
                    style: TextStyle(
                      color: Color(0xff01A092),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Bangers-Regular'
                    ),
                  ),
                  SizedBox(width: 64),
                ],
              ),
            ),
          ),
          Positioned(
            top: 120,
            left: startX,
            child: Row(
              children: List.generate(maxSlots, (index) {
                return Container(
                  width: 50,
                  height: 50,
                  margin: EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xff01A092), width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                );
              }),
            ),
          ),
          if (currentMatches.isNotEmpty)
            Positioned(
              top: 185,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'Match: ${currentMatches.first}   Position: ${currentMatches.last}',
                  style: TextStyle(color: Color(0xFFFFA083), fontSize: 20),
                ),
              ),
            ),
          Positioned(
            top: 230,
            left: 0,
            right: 0,
            child: HistoryList(
              guessHistory: guessHistory,
              difficultyLevel: widget.difficultyLevel,
            ),
          ),
          ...List.generate(10, (index) {
            return Stack(
              children: [
                Positioned(
                  left: positions[index].dx,
                  top: positions[index].dy,
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Color(0xff01A092).withAlpha(50),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  left: currentPositions[index]!.dx,
                  top: currentPositions[index]!.dy,
                  child: GestureDetector(
                    onTap:
                        checkInProgress || correctAnswer
                            ? null
                            : () {
                              if (playerGuess.contains(index)) {
                                deselectNumber(index);
                              } else {
                                selectNumber(index);
                              }
                            },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Color(0xff01A092),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          index.toString(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
          if (correctAnswer)
            Align(
              alignment: const Alignment(0, -0.2),
              child: Lottie.asset(
                'assets/lottie/congrats.json',
                width: 350,
                repeat: false,
              ),
            ),
        ],
      ),
    );
  }
}
