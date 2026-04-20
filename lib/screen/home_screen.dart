import 'package:flutter/material.dart';

import '../widget/home_content.dart';
import '../widget/splash_content.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double splashPageOpacity = 1;
  double homePageOpacity = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 2000), () {
      setState(() {
        splashPageOpacity = 0;
      });
    });
    Future.delayed(Duration(milliseconds: 2300), () {
      setState(() {
        homePageOpacity = 1;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/background.png',
            fit: BoxFit.fill,
            height: double.infinity,
            width: double.infinity,
          ),
          AnimatedOpacity(
            duration: Duration(milliseconds: 300),
            opacity: splashPageOpacity,
              child: SplashContent()
          ),
          AnimatedOpacity(
            duration: Duration(milliseconds: 300),
            opacity: homePageOpacity,
            child: HomeContent()
          ),
        ],
      ),
    );
  }
}
