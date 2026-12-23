import 'package:flutter_test/flutter_test.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/services/cycle_service.dart';

import 'test_helpers.dart';

void main() {
  late CycleService service;
  late UserProfile profile;

  setUp(() {
    service = CycleService();
    profile = makeProfile();
  });

  group('lookups', () {
    group('findCycleById', () {
      test('returns the matching cycle', () {
        final a = Cycle(startDate: day(-60), cycleEndDate: day(-31));
        final b = Cycle(startDate: day(-30));
        profile.cycles.addAll([a, b]);

        expect(service.findCycleById(profile, b.id), same(b));
      });

      test('returns null for an unknown id or an empty profile', () {
        expect(service.findCycleById(profile, 'nope'), isNull);
        profile.cycles.add(Cycle(startDate: day(-1)));
        expect(service.findCycleById(profile, 'nope'), isNull);
      });
    });

    group('findCycleOnDate', () {
      late Cycle first;
      late Cycle second;

      setUp(() {
        first = Cycle(startDate: day(-40), cycleEndDate: day(-11));
        second = Cycle(startDate: day(-10)); // current
        profile.cycles.addAll([first, second]);
      });

      test('finds a date inside a finished cycle', () {
        expect(service.findCycleOnDate(profile, day(-25)), same(first));
      });

      test('start and end dates are inclusive', () {
        expect(service.findCycleOnDate(profile, day(-40)), same(first));
        expect(service.findCycleOnDate(profile, day(-11)), same(first));
        expect(service.findCycleOnDate(profile, day(-10)), same(second));
      });

      test('open-ended current cycle covers today and future dates', () {
        expect(service.findCycleOnDate(profile, day(0)), same(second));
        expect(service.findCycleOnDate(profile, day(30)), same(second));
      });

      test('returns null before the first cycle', () {
        expect(service.findCycleOnDate(profile, day(-41)), isNull);
      });

      test('ignores time of day on the query date', () {
        final lateInDay = DateTime(
          day(-11).year,
          day(-11).month,
          day(-11).day,
          23,
          59,
        );
        expect(service.findCycleOnDate(profile, lateInDay), same(first));
      });

      test('returns null for an empty profile', () {
        expect(service.findCycleOnDate(makeProfile(), day(0)), isNull);
      });
    });

    group('getPeriodLength', () {
      test('is null while the period is ongoing', () {
        expect(service.getPeriodLength(Cycle(startDate: day(-2))), isNull);
      });

      test('counts first and last day', () {
        final c = Cycle(startDate: day(-10), periodEndDate: day(-6));
        expect(service.getPeriodLength(c), 5);
      });

      test('is 1 when the period starts and ends the same day', () {
        final c = Cycle(startDate: day(-3), periodEndDate: day(-3));
        expect(service.getPeriodLength(c), 1);
      });
    });

    group('getCycleLength', () {
      test('is null for the current cycle', () {
        expect(service.getCycleLength(Cycle(startDate: day(-5))), isNull);
      });

      test('counts first and last day', () {
        final c = Cycle(startDate: day(-40), cycleEndDate: day(-11));
        expect(service.getCycleLength(c), 30);
      });
    });

    group('getCurrentCycle / getFinishedCycles', () {
      test('current is null for an empty profile', () {
        expect(service.getCurrentCycle(profile), isNull);
      });

      test('current is null when every cycle is finished', () {
        profile.cycles.add(
          finishedCycle(startOffset: -40, cycleLength: 28, periodLength: 5),
        );
        expect(service.getCurrentCycle(profile), isNull);
      });

      test('returns the open cycle and only the ended ones as finished', () {
        final done = finishedCycle(
          startOffset: -40,
          cycleLength: 28,
          periodLength: 5,
        );
        final current = Cycle(startDate: day(-12));
        profile.cycles.addAll([done, current]);

        expect(service.getCurrentCycle(profile), same(current));
        expect(service.getFinishedCycles(profile), [done]);
      });
    });
  });

  group('getDayOfCycle', () {
    test('is 1 on the start date', () {
      expect(service.getDayOfCycle(Cycle(startDate: day(0)), day(0)), 1);
    });

    test('counts the start date as day 1', () {
      expect(service.getDayOfCycle(Cycle(startDate: day(-4)), day(0)), 5);
    });
  });

  group('getDayOfPeriod', () {
    test('returns the day number while the period is ongoing', () {
      final c = Cycle(startDate: day(-2));
      expect(service.getDayOfPeriod(c, day(0)), 3);
    });

    test('is null before the period starts', () {
      final c = Cycle(startDate: day(2));
      expect(service.getDayOfPeriod(c, day(0)), isNull);
    });

    test('is still set on the last day of the period', () {
      final c = Cycle(startDate: day(-4), periodEndDate: day(0));
      expect(service.getDayOfPeriod(c, day(0)), 5);
    });

    test('is null the day after the period ended', () {
      final c = Cycle(startDate: day(-5), periodEndDate: day(-1));
      expect(service.getDayOfPeriod(c, day(0)), isNull);
    });

    test('is capped at day 7 even if the period is still open', () {
      expect(service.getDayOfPeriod(Cycle(startDate: day(-6)), day(0)), 7);
      expect(service.getDayOfPeriod(Cycle(startDate: day(-7)), day(0)), isNull);
    });
  });

  group('completeOnboarding', () {
    UserProfile onboard({
      String name = 'Mia',
      DateTime? start,
      int periodLength = 5,
      int cycleLength = 28,
    }) => service.completeOnboarding(
      name: name,
      lastPeriodStart: start ?? day(-10),
      periodLength: periodLength,
      cycleLength: cycleLength,
    );

    test('creates a completed profile with one current cycle', () {
      final p = onboard(name: '  Mia  ', start: DateTime(2025, 1, 1, 15, 30));
      // ^ start in the past, with a time component

      expect(p.name, 'Mia');
      expect(p.averageCycleLength, 28);
      expect(p.averagePeriodLength, 5);
      expect(p.onboardingCompleted, isTrue);
      expect(p.completedCycleCount, 0);
      expect(p.cycles, hasLength(1));

      final c = p.cycles.single;
      expect(c.startDate, DateTime(2025, 1, 1));
      expect(c.isCurrent, isTrue);
      expect(c.periodEndDate, isNull);
      expect(c.periodEndEstimated, isTrue);
    });

    test('rejects an empty or blank name', () {
      expect(() => onboard(name: ''), throwsMessage('name'));
      expect(() => onboard(name: '   '), throwsMessage('name'));
    });

    test('rejects a start date in the future but allows today', () {
      expect(() => onboard(start: day(1)), throwsMessage('future'));
      expect(onboard(start: day(0)).cycles.single.startDate, day(0));
    });

    test('rejects a period length below 1', () {
      expect(() => onboard(periodLength: 0), throwsMessage('at least 1 day'));
      expect(() => onboard(periodLength: -3), throwsMessage('at least 1 day'));
    });

    test('rejects a cycle shorter than the period but allows equal', () {
      expect(
        () => onboard(periodLength: 6, cycleLength: 5),
        throwsMessage('Cycle length'),
      );
      expect(onboard(periodLength: 5, cycleLength: 5).averageCycleLength, 5);
    });
  });

  group('startPeriod', () {
    test('on an empty profile adds a current cycle starting today', () {
      final c = service.startPeriod(profile);

      expect(c.startDate, day(0));
      expect(c.isCurrent, isTrue);
      expect(profile.cycles, [c]);
      expect(profile.completedCycleCount, 0);
    });

    test('closes an ongoing cycle the day before and opens a new one', () {
      final old = Cycle(startDate: day(-28));
      profile.cycles.add(old);

      final fresh = service.startPeriod(profile);

      expect(old.cycleEndDate, day(-1));
      expect(service.getCycleLength(old), 28);
      expect(fresh.startDate, day(0));
      expect(service.getCurrentCycle(profile), same(fresh));
      expect(profile.cycles, hasLength(2));
    });

    test('refreshes profile averages from finished cycles', () {
      profile.cycles.add(Cycle(startDate: day(-30)));
      service.startPeriod(profile);

      expect(profile.completedCycleCount, 1);
      expect(profile.averageCycleLength, 30);
    });

    test('throws if the current cycle starts in the future', () {
      profile.cycles.add(Cycle(startDate: day(3)));

      expect(() => service.startPeriod(profile), throwsMessage('after'));
      expect(profile.cycles, hasLength(1)); // nothing was added
    });

    // BUG 1: startPeriod only closes the old cycle when its period is still
    // ongoing. The normal flow is "Period ended", then weeks later
    // "Period starts", so the old cycle is never closed and the profile ends
    // up with two "current" cycles.
    test('closes the old cycle even if its period was already ended', () {
      final old = Cycle(startDate: day(-28), periodEndDate: day(-23));
      profile.cycles.add(old);

      final fresh = service.startPeriod(profile);

      expect(old.cycleEndDate, day(-1));
      expect(service.getCurrentCycle(profile), same(fresh));
    });

    // BUG 1b: starting a period on the same day the cycle began gives the old
    // cycle an end date (yesterday) before its start date.
    test('returns the existing cycle if it already started today', () {
      final existing = Cycle(startDate: day(0));
      profile.cycles.add(existing);

      expect(service.startPeriod(profile), same(existing));
      expect(profile.cycles, hasLength(1));
    });
  });

  group('endPeriod', () {
    test('throws when there is no current cycle', () {
      expect(() => service.endPeriod(profile), throwsMessage('no cycle'));

      profile.cycles.add(
        finishedCycle(startOffset: -40, cycleLength: 28, periodLength: 5),
      );
      expect(() => service.endPeriod(profile), throwsMessage('no cycle'));
    });

    test('throws when the period already ended', () {
      profile.cycles.add(Cycle(startDate: day(-5), periodEndDate: day(-2)));
      expect(() => service.endPeriod(profile), throwsMessage('already ended'));
    });

    test('throws when the cycle starts in the future', () {
      profile.cycles.add(Cycle(startDate: day(2)));
      expect(() => service.endPeriod(profile), throwsMessage('before it'));
    });

    test('sets periodEndDate to today as a real (non-estimated) end', () {
      final c = Cycle(startDate: day(-3));
      profile.cycles.add(c);

      final result = service.endPeriod(profile);

      expect(result, same(c));
      expect(c.periodEndDate, day(0));
      expect(c.periodEndEstimated, isFalse);
      expect(service.getPeriodLength(c), 4);
    });

    test('works when the period started today (1-day period)', () {
      final c = Cycle(startDate: day(0));
      profile.cycles.add(c);

      service.endPeriod(profile);

      expect(service.getPeriodLength(c), 1);
    });

    // BUG 4: getDayOfPeriod stops at day 7, but endPeriod accepts day 8 as a
    // real end date, so a period can be 8 days long.
    test('caps a forgotten period at 7 days and marks it estimated', () {
      final c = Cycle(startDate: day(-10));
      profile.cycles.add(c);

      service.endPeriod(profile);

      expect(c.periodEndDate, day(-4)); // start + 6 = day 7 of the period
      expect(c.periodEndEstimated, isTrue);
      expect(service.getPeriodLength(c), 7);
    });

    test('day 7 is a valid real end; day 8 is capped and estimated', () {
      final onDay7 = Cycle(startDate: day(-6)); // today is day 7
      profile.cycles.add(onDay7);
      service.endPeriod(profile);
      expect(onDay7.periodEndDate, day(0));
      expect(onDay7.periodEndEstimated, isFalse);
      expect(service.getPeriodLength(onDay7), 7);

      final other = makeProfile();
      final onDay8 = Cycle(startDate: day(-7)); // today is day 8
      other.cycles.add(onDay8);
      service.endPeriod(other);
      expect(onDay8.periodEndDate, day(-1));
      expect(onDay8.periodEndEstimated, isTrue);
      expect(service.getPeriodLength(onDay8), 7);
    });
  });

  group('recalculateProfile', () {
    test('with no finished cycles keeps the onboarding averages', () {
      profile.cycles.add(Cycle(startDate: day(-5)));

      service.recalculateProfile(profile);

      expect(profile.completedCycleCount, 0);
      expect(profile.averageCycleLength, 28);
      expect(profile.averagePeriodLength, 5);
    });

    test('averages cycle and period lengths of finished cycles', () {
      profile.cycles.addAll([
        finishedCycle(startOffset: -100, cycleLength: 26, periodLength: 4),
        finishedCycle(startOffset: -74, cycleLength: 30, periodLength: 6),
        Cycle(startDate: day(-44)),
      ]);

      service.recalculateProfile(profile);

      expect(profile.completedCycleCount, 2);
      expect(profile.averageCycleLength, 28);
      expect(profile.averagePeriodLength, 5);
    });

    test('rounds averages to the nearest day', () {
      profile.cycles.addAll([
        finishedCycle(startOffset: -100, cycleLength: 28, periodLength: 5),
        finishedCycle(startOffset: -72, cycleLength: 31, periodLength: 5),
      ]);

      service.recalculateProfile(profile);

      expect(profile.averageCycleLength, 30); // 29.5 -> 30
    });

    test('excludes estimated period ends from the period average', () {
      profile.cycles.addAll([
        finishedCycle(startOffset: -100, cycleLength: 28, periodLength: 3),
        finishedCycle(
          startOffset: -72,
          cycleLength: 28,
          periodLength: 8,
          periodEndEstimated: true,
        ),
      ]);

      service.recalculateProfile(profile);

      expect(profile.averagePeriodLength, 3);
      expect(profile.averageCycleLength, 28); // still uses both cycles
    });

    test(
      'keeps the old period average if no finished cycle has a real end',
      () {
        profile.cycles.add(
          finishedCycle(
            startOffset: -40,
            cycleLength: 28,
            periodLength: 7,
            periodEndEstimated: true,
          ),
        );

        service.recalculateProfile(profile);

        expect(profile.averagePeriodLength, 5);
      },
    );

    test('ignores finished cycles whose period end was never set', () {
      profile.cycles.add(Cycle(startDate: day(-40), cycleEndDate: day(-13)));

      service.recalculateProfile(profile);

      expect(profile.averageCycleLength, 28);
      expect(profile.averagePeriodLength, 5);
    });
  });

  group('calculateAverage', () {
    test('single value', () => expect(service.calculateAverage([5]), 5));
    test('exact mean', () => expect(service.calculateAverage([28, 30]), 29));
    test('rounds .5 up', () => expect(service.calculateAverage([1, 2]), 2));
    test('rounds down below .5', () {
      expect(service.calculateAverage([28, 28, 29]), 28);
    });
  });
}
