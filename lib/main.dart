import 'package:flutter/material.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/services/daily_log_service.dart';
import 'package:period_tracking_app/ui/main_screen.dart';
import 'package:period_tracking_app/ui/screens/cycle_history_screen.dart';
import 'package:period_tracking_app/ui/screens/onboarding/onboarding_flow.dart';
import 'package:period_tracking_app/ui/screens/welcome_screen.dart';

import 'ui/my_period_tracking_app.dart';

void main() {
  final CycleService cycleService = CycleService();
  final DailyLogService logService = DailyLogService();
  // UserProfile profile = UserProfile(
  //   name: 'Test',
  //   averageCycleLength: 29,
  //   averagePeriodLength: 5,
  // );

  // profile.cycles.addAll([
  //   Cycle(
  //     startDate: DateTime(2026, 6, 1),
  //     periodEndDate: DateTime(2026, 6, 5),
  //     cycleEndDate: DateTime(2026, 6, 28),
  //   ),
  //   Cycle(
  //     startDate: DateTime(2026, 6, 29),
  //     periodEndDate: DateTime(2026, 7, 3),
  //     cycleEndDate: DateTime(2026, 7, 28),
  //   ),
  //   Cycle(
  //     startDate: DateTime(2026, 7, 29),
  //     periodEndDate: DateTime(2026, 8, 3),
  //     cycleEndDate: DateTime(2026, 8, 25),
  //   ),
  //   Cycle(
  //     startDate: DateTime(2026, 8, 26),
  //     periodEndDate: DateTime(2026, 8, 30),
  //     cycleEndDate: DateTime(2026, 9, 26),
  //   ),
  //   Cycle(
  //     startDate: DateTime(2026, 9, 27),
  //     periodEndDate: DateTime(2026, 10, 1),
  //     cycleEndDate: DateTime(2026, 10, 24),
  //   ),
  //   Cycle(
  //     startDate: DateTime(2026, 10, 25),
  //     periodEndDate: DateTime(2026, 10, 30),
  //     cycleEndDate: DateTime(2026, 11, 23),
  //   ),
  // ]);

  // cycleService.profile = profile;

  // runApp(MaterialApp(home: CycleHistoryScreen(cycleService: cycleService)));

  runApp(MyPeriodTrackingApp(cycleService: cycleService , dailylogService :logService ));
}
