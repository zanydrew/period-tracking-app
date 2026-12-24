import 'package:flutter_test/flutter_test.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/services/analysis_service.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/utils/date_utils.dart';

// CycleService uses the real date, so every date below is relative to today.
final DateTime today = dateOnly(DateTime.now());

DateTime daysAgo(int days) =>
    DateTime(today.year, today.month, today.day - days);

/// A finished cycle that starts on [start] and lasts [length] days.
Cycle finishedCycleFrom(DateTime start, int length) {
  final cycle = Cycle(startDate: start);
  cycle.cycleEndDate = DateTime(
    start.year,
    start.month,
    start.day + length - 1,
  );
  return cycle;
}

/// A finished cycle that started [startedDaysAgo] days ago.
Cycle finishedCycle(int startedDaysAgo, int length) =>
    finishedCycleFrom(daysAgo(startedDaysAgo), length);

/// The cycle that is still going (no end date yet).
Cycle currentCycle(int startedDaysAgo) =>
    Cycle(startDate: daysAgo(startedDaysAgo));

UserProfile profileWith(List<Cycle> cycles, {int periodLength = 5}) {
  final profile = UserProfile(
    name: 'Sarah',
    averageCycleLength: 28,
    averagePeriodLength: periodLength,
    onboardingCompleted: true,
  );
  profile.cycles.addAll(cycles);
  return profile;
}

/// Three finished cycles and the current one:
///   started 250 days ago: 40 days  (older than 6 months)
///   started 150 days ago: 26 days  (older than 3 months)
///   started  60 days ago: 32 days
///   started  28 days ago: current cycle
UserProfile threeCyclesProfile() => profileWith([
  finishedCycle(250, 40),
  finishedCycle(150, 26),
  finishedCycle(60, 32),
  currentCycle(28),
]);

void main() {
  final service = AnalysisService();

  group('group name', () {});
  (
    'Average / Shortest / Longest cards',
    () {
      test('use every finished cycle for "All"', () {
        final profile = threeCyclesProfile();

        expect(service.getAverageCycleLength(profile, HistoryRange.all), 33);
        // (40 + 26 + 32) / 3 = 32.67
        expect(service.getShortestCycleLength(profile, HistoryRange.all), 26);
        expect(service.getLongestCycleLength(profile, HistoryRange.all), 40);
      });

      test('ignore the current cycle', () {
        final profile = profileWith([finishedCycle(60, 30), currentCycle(20)]);

        expect(service.getAverageCycleLength(profile, HistoryRange.all), 30);
        expect(service.getShortestCycleLength(profile, HistoryRange.all), 30);
        expect(service.getLongestCycleLength(profile, HistoryRange.all), 30);
      });

      test('round the average to whole days', () {
        final profile = profileWith([
          finishedCycle(100, 28),
          finishedCycle(70, 31),
        ]);

        expect(service.getAverageCycleLength(profile, HistoryRange.all), 30);
        // (28 + 31) / 2 = 29.5
      });

      test('only count cycles that started inside the chosen range', () {
        final profile = threeCyclesProfile();

        // Last 6 months: the 250-days-ago cycle is too old.
        expect(
          service.getAverageCycleLength(profile, HistoryRange.last6Months),
          29,
        ); // (26 + 32) / 2
        expect(
          service.getShortestCycleLength(profile, HistoryRange.last6Months),
          26,
        );
        expect(
          service.getLongestCycleLength(profile, HistoryRange.last6Months),
          32,
        );

        // Last 3 months: only the 60-days-ago cycle is left.
        expect(
          service.getAverageCycleLength(profile, HistoryRange.last3Months),
          32,
        );
        expect(
          service.getShortestCycleLength(profile, HistoryRange.last3Months),
          32,
        );
        expect(
          service.getLongestCycleLength(profile, HistoryRange.last3Months),
          32,
        );
      });

      test('are null when there is no finished cycle in the range', () {
        // Only the current cycle.
        final fresh = profileWith([currentCycle(5)]);
        expect(service.getAverageCycleLength(fresh, HistoryRange.all), isNull);
        expect(service.getShortestCycleLength(fresh, HistoryRange.all), isNull);
        expect(service.getLongestCycleLength(fresh, HistoryRange.all), isNull);

        // A finished cycle, but older than 6 months.
        final old = profileWith([finishedCycle(400, 28), currentCycle(5)]);
        expect(
          service.getAverageCycleLength(old, HistoryRange.last6Months),
          isNull,
        );
        expect(service.getAverageCycleLength(old, HistoryRange.all), 28);
      });

      test(
        'boundary: a cycle starting exactly on the cutoff date is included',
        () {
          // Same cutoff CycleService uses for "Last 3 Months".
          final cutoff = DateTime(today.year, today.month - 3, today.day);
          final onCutoff = finishedCycleFrom(cutoff, 30);
          final dayBefore = finishedCycleFrom(
            DateTime(cutoff.year, cutoff.month, cutoff.day - 1),
            50,
          );
          final profile = profileWith([dayBefore, onCutoff, currentCycle(5)]);

          // Only the cycle on the cutoff counts; the one a day older does not.
          expect(
            service.getAverageCycleLength(profile, HistoryRange.last3Months),
            30,
          );
        },
      );
    },
  );

  group('isInsideRange (range = her average period length)', () {
    test('a cycle close to the average is inside, a far one is outside', () {
      final profile = threeCyclesProfile(); // average 33, period length 5

      expect(
        service.isInsideRange(profile, profile.cycles[0], HistoryRange.all),
        isFalse,
      ); // 40 days: 7 away
      expect(
        service.isInsideRange(profile, profile.cycles[1], HistoryRange.all),
        isFalse,
      ); // 26 days: 7 away
      expect(
        service.isInsideRange(profile, profile.cycles[2], HistoryRange.all),
        isTrue,
      ); // 32 days: 1 away
    });

    test('boundary: exactly the period length away is inside, one day more '
        'is outside', () {
      // Average 33, period length 5 -> inside means 28..38.
      final inside = profileWith([
        finishedCycle(100, 28),
        finishedCycle(60, 38),
      ]);
      for (final cycle in inside.cycles) {
        expect(service.isInsideRange(inside, cycle, HistoryRange.all), isTrue);
      }

      // Average 33 -> 27 and 39 are 6 days away.
      final outside = profileWith([
        finishedCycle(100, 27),
        finishedCycle(60, 39),
      ]);
      for (final cycle in outside.cycles) {
        expect(
          service.isInsideRange(outside, cycle, HistoryRange.all),
          isFalse,
        );
      }
    });

    test('the range follows her average period length', () {
      // Average 33, the 24-day cycle is 9 days away.
      final profile = profileWith([
        finishedCycle(100, 24),
        finishedCycle(60, 42),
      ]);
      final cycle = profile.cycles.first;

      expect(service.isInsideRange(profile, cycle, HistoryRange.all), isFalse);

      profile.averagePeriodLength = 9; // now 9 days away is still inside
      expect(service.isInsideRange(profile, cycle, HistoryRange.all), isTrue);
    });

    test('the current cycle is not judged yet', () {
      final profile = threeCyclesProfile();
      final current = profile.cycles.last;

      expect(service.isInsideRange(profile, current, HistoryRange.all), isTrue);
    });

    test(
      'with no finished cycle in the range every cycle counts as inside',
      () {
        final profile = profileWith([finishedCycle(400, 28), currentCycle(5)]);
        final oldCycle = profile.cycles.first;

        // The old cycle is outside "Last 6 Months", so there is no average.
        expect(
          service.isInsideRange(profile, oldCycle, HistoryRange.last6Months),
          isTrue,
        );
      },
    );
  });
}
