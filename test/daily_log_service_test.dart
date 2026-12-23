import 'package:flutter_test/flutter_test.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/daily_log.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/services/daily_log_service.dart';

import 'test_helpers.dart';

void main() {
  // DailyLogService accepts a clock, so these tests use a fixed date.
  final now = DateTime(2025, 3, 15, 14, 30);
  final logDay = DateTime(2025, 3, 15);

  late UserProfile profile;
  late Cycle cycle;
  late DailyLogService service;

  setUp(() {
    profile = makeProfile();
    cycle = Cycle(startDate: DateTime(2025, 3, 10)); // current cycle
    profile.cycles.add(cycle);
    service = DailyLogService(clock: now);
  });

  group('addLog', () {
    test('saves the log in the cycle that contains the date', () {
      final log = service.addLog(
        profile,
        flow: FlowLevel.medium,
        bloodColor: BloodColor.brightRed,
        cramps: CrampLevel.slightly,
        moods: {Mood.tired, Mood.sad},
        bodySymptoms: {BodySymptom.headache},
      );

      expect(log, isNotNull);
      expect(cycle.logs, [log]);
      expect(log!.date, logDay); // time of day stripped
      expect(log.flow, FlowLevel.medium);
      expect(log.bloodColor, BloodColor.brightRed);
      expect(log.cramps, CrampLevel.slightly);
      expect(log.moods, {Mood.tired, Mood.sad});
      expect(log.bodySymptoms, {BodySymptom.headache});
    });

    test('a single field is enough to count as a log', () {
      expect(service.addLog(profile, moods: {Mood.happy}), isNotNull);
      expect(cycle.logs, hasLength(1));
    });

    test('returns null and saves nothing when nothing is selected', () {
      expect(service.addLog(profile), isNull);
      expect(cycle.logs, isEmpty);
    });

    test('throws when no cycle covers the date', () {
      expect(
        () => service.addLog(makeProfile(), flow: FlowLevel.little),
        throwsMessage('Start a period first'),
      );
    });

    test('throws when the date is after a finished cycle', () {
      final p = makeProfile();
      p.cycles.add(
        Cycle(
          startDate: DateTime(2025, 2, 1),
          cycleEndDate: DateTime(2025, 2, 28),
        ),
      );

      expect(
        () => DailyLogService(clock: now).addLog(p, flow: FlowLevel.little),
        throwsMessage('No cycle'),
      );
    });

    test('puts the log in the right cycle when there are several', () {
      final older = Cycle(
        startDate: DateTime(2025, 2, 10),
        cycleEndDate: DateTime(2025, 3, 9),
      );
      profile.cycles.insert(0, older);

      service.addLog(profile, flow: FlowLevel.large);

      expect(older.logs, isEmpty);
      expect(cycle.logs, hasLength(1));
    });

    // BUG 2: the doc comment says logging twice on one day replaces the old log,
    // and that saving an empty log removes the existing one. The code only
    // appends, so the same day ends up with duplicate logs and getLog keeps
    // returning the first (stale) one.
    test('logging twice on the same day replaces the earlier log', () {
      service.addLog(profile, flow: FlowLevel.little);
      final second = service.addLog(profile, flow: FlowLevel.heavy);

      expect(cycle.logs, hasLength(1));
      expect(service.getLog(profile, logDay), same(second));
    });

    test('saving an empty log removes the existing log for that day', () {
      service.addLog(profile, flow: FlowLevel.little);
      service.addLog(profile);

      expect(service.getLog(profile, logDay), isNull);
    });

    // BUG 3: the parameters are nullable (Set<Mood>?) but DailyLog.isEmpty does
    // moods!, so passing null explicitly throws a TypeError.
    test('explicit null moods/bodySymptoms are treated as empty', () {
      expect(
        service.addLog(
          profile,
          flow: FlowLevel.little,
          moods: null,
          bodySymptoms: null,
        ),
        isNotNull,
      );
    });
  });

  group('getLog', () {
    test('returns null when no cycle covers the date', () {
      expect(service.getLog(profile, DateTime(2025, 1, 1)), isNull);
    });

    test('returns null when the cycle has no log for that day', () {
      expect(service.getLog(profile, logDay), isNull);
    });

    test('returns the log for the day, ignoring time of day', () {
      final log = service.addLog(profile, flow: FlowLevel.medium);

      expect(service.getLog(profile, logDay), same(log));
      expect(service.getLog(profile, DateTime(2025, 3, 15, 23, 59)), same(log));
    });

    test('does not return a log saved on another day', () {
      cycle.logs.add(
        DailyLog(date: DateTime(2025, 3, 14), flow: FlowLevel.little),
      );

      expect(service.getLog(profile, logDay), isNull);
      expect(service.getLog(profile, DateTime(2025, 3, 14)), isNotNull);
    });
  });
}
