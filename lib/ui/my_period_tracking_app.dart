import 'package:flutter/material.dart';
import 'package:period_tracking_app/models/daily_log.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/services/daily_log_service.dart';
import 'package:period_tracking_app/ui/main_screen.dart';
import 'package:period_tracking_app/ui/screens/cycle_history_screen.dart';
import 'package:period_tracking_app/ui/screens/onboarding/name_screen.dart';
import 'package:period_tracking_app/ui/screens/onboarding/onboarding_flow.dart';
import 'package:period_tracking_app/ui/widget/my_app_bar.dart';

import 'screens/welcome_screen.dart';
import 'screens/home_screen.dart';

class MyPeriodTrackingApp extends StatelessWidget {
  final CycleService cycleService;
  final DailyLogService dailylogService;
  const MyPeriodTrackingApp({super.key, required this.cycleService , required this.dailylogService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Period Tracking App',

      home: cycleService.profile == null
          ? PageView(
              scrollDirection: Axis.vertical,
              children: [
                // CycleHistoryScreen(cycleService: cycleService),
                const WelcomeScreen(isPullup: false),
                OnboardingFlow(cycleService: cycleService , logService: dailylogService ,),
              ],
            )
          : PageView(
              scrollDirection: Axis.vertical,
              children: [
                const WelcomeScreen(isPullup: false),
                Mainscreen(cycleService: cycleService , dailylogService : dailylogService),
              ],
            ),
    );
  }
}
