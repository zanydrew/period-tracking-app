import 'package:flutter/material.dart';

import '../theme/theme.dart';

import 'package:flutter_svg/flutter_svg.dart';

// List<String> images = [
//   "assets/w4-s2/bird.jpg",
//   "assets/w4-s2/bird2.jpg",
//   "assets/w4-s2/insect.jpg",
//   "assets/w4-s2/girl.jpg",
//   "assets/w4-s2/man.jpg",
// ];

String logo = "assets/logo.svg";
String pullUp = "assets/pullUp.svg";

class WelcomeScreen extends StatelessWidget {
  final bool isPullup;
  const WelcomeScreen({super.key, this.isPullup = true});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.topEnd,
            transform: GradientRotation(90),
            colors: [AppColors.button, AppColors.background, AppColors.button],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Welcome to"),
              SvgPicture.asset(logo),
              //logo charector
              Text("Your Sweetest Cycle Companion"),
              SizedBox(height: 60),
              if (isPullup) SvgPicture.asset(pullUp, height: 30, width: 10),
            ],
          ),
        ),
      ),
    );
  }
}
