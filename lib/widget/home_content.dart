import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../model/difficulty_level.dart';
import 'difficulty_botton.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  final String url = 'https://sites.google.com/view/guessmonsters';

  Future<void> _launchURL() async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: Alignment(0, -0.1),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Difficulty',
                style: TextStyle(
                  color: Colors.white,
                  letterSpacing: 1,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Bangers-Regular',
                ),
              ),
              SizedBox(width: 220, child: Divider()),
              SizedBox(height: 50),
              DifficultyButton(
                difficultyLevel: DifficultyLevel(label: 'Easy', difficulty: 3),
              ),
              DifficultyButton(
                difficultyLevel: DifficultyLevel(
                  label: 'Medium',
                  difficulty: 4,
                ),
              ),
              DifficultyButton(
                difficultyLevel: DifficultyLevel(label: 'Hard', difficulty: 5),
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment(-0.8, 0.9),
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => _launchURL(),
            child: Text(
              'Privacy Policy',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
