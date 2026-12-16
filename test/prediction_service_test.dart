import 'package:flutter_test/flutter_test.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/prediction.dart';
import 'package:period_tracking_app/services/prediction_service.dart';

import 'test_helpers.dart';

void main() {
  late PredictionService service;

  setUp(() => service = PredictionService());

  group('calculate', () {
    test(
      'predicts start = cycle start + avg cycle, end = start + period - 1',
      () {
        final profile = makeProfile(cycleLength: 28, periodLength: 5);
        final cycle = Cycle(startDate: DateTime(2025, 1, 1));

        final p = service.calculate(currentCycle: cycle, profile: profile);

        expect(p.predictionStart, DateTime(2025, 1, 29));
        expect(p.predictionEnd, DateTime(2025, 2, 2));
      },
    );

    test('a 1-day period starts and ends on the same day', () {
      final profile = makeProfile(cycleLength: 28, periodLength: 1);
      final p = service.calculate(
        currentCycle: Cycle(startDate: DateTime(2025, 1, 1)),
        profile: profile,
      );

      expect(p.predictionEnd, p.predictionStart);
    });

    test('handles leap-year February', () {
      final profile = makeProfile(cycleLength: 28, periodLength: 5);
      final p = service.calculate(
        currentCycle: Cycle(startDate: DateTime(2024, 2, 10)),
        profile: profile,
      );

      expect(p.predictionStart, DateTime(2024, 3, 9));
      expect(p.predictionEnd, DateTime(2024, 3, 13));
    });

    test('uses the profile averages, not the cycle itself', () {
      final cycle = Cycle(startDate: DateTime(2025, 1, 1));

      final p30 = service.calculate(
        currentCycle: cycle,
        profile: makeProfile(cycleLength: 30, periodLength: 5),
      );

      expect(p30.predictionStart, DateTime(2025, 1, 31));
    });
  });

  // BUG 5: only fails in a time zone with daylight saving (e.g. US Eastern).
  group('calculate across daylight saving', () {
    test('lands on the right date after the US fall-back day', () {
      final p = service.calculate(
        currentCycle: Cycle(startDate: DateTime(2025, 10, 20)),
        profile: makeProfile(cycleLength: 28, periodLength: 5),
      );

      expect(p.predictionStart, DateTime(2025, 11, 17));
      expect(p.predictionEnd, DateTime(2025, 11, 21));
    });
  });

  group('predictNext', () {
    test('is null when there is no current cycle', () {
      expect(service.predictNext(makeProfile()), isNull);

      final profile = makeProfile();
      profile.cycles.add(
        finishedCycle(startOffset: -40, cycleLength: 28, periodLength: 5),
      );
      expect(service.predictNext(profile), isNull);
    });

    test('predicts from the current cycle, not from finished ones', () {
      final profile = makeProfile(cycleLength: 28, periodLength: 5);
      profile.cycles.addAll([
        finishedCycle(startOffset: -60, cycleLength: 28, periodLength: 5),
        Cycle(startDate: day(-10)),
      ]);

      final p = service.predictNext(profile)!;

      expect(p.predictionStart, day(18));
      expect(p.predictionEnd, day(22));
    });
  });

  group('days until / overdue / late', () {
    final prediction = Prediction(
      predictionStart: DateTime(2025, 3, 10),
      predictionEnd: DateTime(2025, 3, 14),
    );

    test('before the predicted start', () {
      final t = DateTime(2025, 3, 7);
      expect(service.daysUntilStart(prediction, t), 3);
      expect(service.isOverdue(prediction, t), isFalse);
      expect(service.daysLate(prediction, t), 0);
    });

    test('on the predicted start day it is not overdue', () {
      final t = DateTime(2025, 3, 10);
      expect(service.daysUntilStart(prediction, t), 0);
      expect(service.isOverdue(prediction, t), isFalse);
      expect(service.daysLate(prediction, t), 0);
    });

    test('after the predicted start it is overdue', () {
      final t = DateTime(2025, 3, 13);
      expect(service.daysUntilStart(prediction, t), -3);
      expect(service.isOverdue(prediction, t), isTrue);
      expect(service.daysLate(prediction, t), 3);
    });

    test('one day late', () {
      final t = DateTime(2025, 3, 11);
      expect(service.isOverdue(prediction, t), isTrue);
      expect(service.daysLate(prediction, t), 1);
    });

    test('ignores time of day', () {
      expect(
        service.daysUntilStart(prediction, DateTime(2025, 3, 9, 23, 59)),
        1,
      );
    });
  });
}
