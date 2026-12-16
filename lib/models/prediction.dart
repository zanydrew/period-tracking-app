import 'package:period_tracking_app/utils/date_utils.dart';

class Prediction {
  final DateTime predictionStart;
  final DateTime predictionEnd;
  final DateTime earliest;
  final DateTime latest;

  // ex: predicted date: 29-10-2025 and actual start date(today): 30-10-2025
  // 29-30 = -1

  Prediction({
    required DateTime predictionStart,
    required DateTime predictionEnd,
    required DateTime earliest,
    required DateTime latest,
  }) : predictionStart = dateOnly(predictionStart),
       predictionEnd = dateOnly(predictionEnd),
       earliest = dateOnly(earliest),
       latest = dateOnly(latest);
}
