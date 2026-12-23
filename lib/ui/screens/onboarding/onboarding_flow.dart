import 'package:flutter/material.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/services/daily_log_service.dart';
import 'package:period_tracking_app/ui/main_screen.dart';

import 'name_screen.dart';
import 'period_start_screen.dart';
import 'cycle_length_screen.dart';
import 'period_length_screen.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key, required this.cycleService , required this.logService});

  final CycleService cycleService;
  final DailyLogService logService;

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  int _step = 0;
  String _name = '';
  DateTime _periodStart = DateTime.now();
  int _cycleLength = 30;
  int _periodLength = 5;

  void goNext() => setState(() => _step++);
  void goBack() => setState(() => _step--);

  void finish() {
    widget.cycleService.profile = widget.cycleService.completeOnboarding(
      name: _name,
      lastPeriodStart: _periodStart,
      cycleLength: _cycleLength,
      periodLength: _periodLength,
      
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Mainscreen(cycleService: widget.cycleService , dailylogService:widget.logService ,),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // IndexedStack: Switching Between screens without rebuilding it
    // IndexedStack remember every screen's input when tap back
    return IndexedStack(
      index: _step,
      children: [
        NameScreen(
          onNext: (name) {
            _name = name;
            goNext();
          },
        ),
        PeriodStartScreen(
          onBack: goBack,
          onNext: (date) {
            _periodStart = date;
            goNext();
          },
        ),
        PeriodLengthScreen(
          onBack: goBack,
          onNext: (days) {
            _periodLength = days;
            goNext();
          },
        ),
        CycleLengthScreen(
          onBack: goBack,
          onNext: (days) {
            _cycleLength = days;
            finish();
          },
        ),
      ],
    );
  }
}
