import 'package:flutter_test/flutter_test.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/utils/date_utils.dart';

/// Today at midnight. CycleService reads DateTime.now() itself, so tests
/// build their dates relative to this instead of hard-coding calendar dates.
DateTime get today => dateOnly(DateTime.now());

/// Midnight [offset] days from today (negative = past).
DateTime day(int offset) =>
    DateTime(today.year, today.month, today.day + offset);

UserProfile makeProfile({int cycleLength = 28, int periodLength = 5}) =>
    UserProfile(
      name: 'Test',
      averageCycleLength: cycleLength,
      averagePeriodLength: periodLength,
    );

/// A finished cycle that started [startOffset] days from today.
Cycle finishedCycle({
  required int startOffset,
  required int cycleLength,
  required int periodLength,
  bool periodEndEstimated = false,
}) => Cycle(
  startDate: day(startOffset),
  periodEndDate: day(startOffset + periodLength - 1),
  cycleEndDate: day(startOffset + cycleLength - 1),
  periodEndEstimated: periodEndEstimated,
);

/// Matches an Exception whose message contains [text].
Matcher throwsMessage(String text) => throwsA(
  isA<Exception>().having((e) => e.toString(), 'message', contains(text)),
);
