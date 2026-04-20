import 'package:flutter/material.dart';
import '../model/difficulty_level.dart';
import '../screen/game_screen.dart';

class DifficultyButton extends StatelessWidget {
  final DifficultyLevel difficultyLevel;
  final Function()? onTap;

  const DifficultyButton({
    super.key,
    required this.difficultyLevel,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap:
          () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (c) => NumberGuessGame(difficultyLevel: difficultyLevel),
            ),
          ),
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(4),
        margin: EdgeInsets.only(bottom: 32),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.black26,
          border: Border.all(width: 1, color: Color(0xFFD9D9D9)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.play_arrow_outlined, color: Color(0xFFD9D9D9), size: 40),
            SizedBox(width: 20),
            Text(
              difficultyLevel.label,
              style: TextStyle(
                color: Color(0xFFD9D9D9),
                letterSpacing: 1,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                fontFamily: 'Bangers-Regular',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
