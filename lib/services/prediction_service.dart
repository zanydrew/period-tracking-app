import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/prediction.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/utils/date_utils.dart';

// Service for  "Calculate the next period date"
class PredictionService {
  final CycleService _cycleService;

  PredictionService({CycleService? cycleService})
    : _cycleService = cycleService ?? CycleService();

  /// The prediction never extends further than this from the predicted date.
  static const int maxExtendDays = 7;

  /// predictedStart = current cycle start + average cycle length
  /// predictedEnd   = predictedStart + average period length - 1
  Prediction calculate({
    required Cycle currentCycle,
    required UserProfile profile,
  }) {
    final start = currentCycle.startDate;

    // Cycle length counts the first day, so day 1 + 28 = day 1 of next cycle.
    final predictedStart = start.add(
      Duration(days: profile.averageCycleLength),
    );
    final predictedEnd = predictedStart.add(
      Duration(days: profile.averagePeriodLength - 1),
    );

    DateTime earliest;
    DateTime latest;

    earliest = predictedStart.add(Duration(days: -maxExtendDays));
    latest = predictedStart.add(Duration(days: maxExtendDays));

    // if (earliest.isAfter(predictedStart)) earliest = predictedStart;
    // if (latest.isBefore(predictedStart)) latest = predictedStart;

    return Prediction(
      predictionStart: predictedStart,
      predictionEnd: predictedEnd,
      earliest: earliest,
      latest: latest,
    );
  }

  /// null when there is no current cycle.
  Prediction? predictNext(UserProfile profile) {
    final current = _cycleService.getCurrentCycle(profile);
    if (current == null) return null;
    return calculate(currentCycle: current, profile: profile);
  }

  /// Days until the predicted start; negative when overdue.
  int daysUntil(Prediction p, DateTime today) =>
      daysBetween(today, p.predictionStart);

  bool isOverdue(Prediction p, DateTime today) => daysUntil(p, today) < 0;

  /// Days past the predicted start; 0 if not overdue yet.
  int daysLate(Prediction p, DateTime today) {
    final d = daysUntil(p, today);
    return d < 0 ? -d : 0;
  }
}
