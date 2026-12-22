import 'package:flutter/material.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/ui/main_screen.dart';
import 'package:period_tracking_app/ui/screens/onboarding/onboarding_flow.dart';
import 'package:period_tracking_app/ui/screens/welcome_screen.dart';

import 'ui/my_period_tracking_app.dart';

void main() {
  final CycleService cycleService = CycleService();

  runApp(MyPeriodTrackingApp(cycleService: cycleService));
}
