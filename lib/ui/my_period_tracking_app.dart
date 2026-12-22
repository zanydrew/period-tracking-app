import 'package:flutter/material.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/ui/main_screen.dart';
import 'package:period_tracking_app/ui/screens/onboarding/name_screen.dart';
import 'package:period_tracking_app/ui/screens/onboarding/onboarding_flow.dart';
import 'package:period_tracking_app/ui/widget/my_app_bar.dart';

import 'screens/welcome_screen.dart';
import 'screens/home_screen.dart';

class MyPeriodTrackingApp extends StatelessWidget {
  final CycleService cycleService;
  const MyPeriodTrackingApp({super.key, required this.cycleService});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Period Tracking App',

      home: PageView(
        scrollDirection: Axis.vertical,
        children: [
          // WelcomeScreen(title: "Your Sweetest Cycle Companion"),
          OnboardingFlow(cycleService: cycleService),
        ],
      ),
    );
  }
}
