import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: Alignment(0, -0.4),
          child: SvgPicture.asset(height: 200, 'assets/images/monster.svg'),
        ),
        Align(
          alignment: Alignment(0, 0.2),
          child: SizedBox(
            height: 200,
            width: 300,
            child: Stack(
              children: [
                Center(
                  child: Text(
                    'Guess\nMonsters',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Bangers-Regular',
                      letterSpacing: 4,
                      foreground:
                          Paint()
                            ..style = PaintingStyle.stroke
                            ..strokeWidth = 2
                            ..color = Colors.white,
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    'Guess\nMonsters',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 60,
                      letterSpacing: 4,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Bangers-Regular',
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
