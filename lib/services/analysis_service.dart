import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/services/cycle_service.dart';

class AnalysisService {
  final CycleService _cycleService;

  AnalysisService({CycleService? cycleService})
    : _cycleService = cycleService ?? CycleService();

  List<int> _getCycleLengths(UserProfile profile, HistoryRange range) {
    final lengths = <int>[];
    for (final cycle in _cycleService.getCycleHistory(profile, range)) {
      lengths.add(_cycleService.getCycleLength(cycle)!);
    }
    return lengths;
  }

  int? getAverageCycleLength(UserProfile profile, HistoryRange range) {
    final lengths = _getCycleLengths(profile, range);
    if (lengths.isEmpty) return null;
    return _cycleService.calculateAverage(lengths);
  }

  int? getShortestCycleLength(UserProfile profile, HistoryRange range) {
    final lengths = _getCycleLengths(profile, range);
    if (lengths.isEmpty) return null;

    var shortest = lengths.first;
    for (final length in lengths) {
      if (length < shortest) shortest = length;
    }
    return shortest;
  }

  int? getLongestCycleLength(UserProfile profile, HistoryRange range) {
    final lengths = _getCycleLengths(profile, range);
    if (lengths.isEmpty) return null;

    var longest = lengths.first;
    for (final length in lengths) {
      if (length > longest) longest = length;
    }
    return longest;
  }

  // A cycle is inside range when its length is at most the average period lengthaway from the average cycle length
  bool isInsideRange(UserProfile profile, Cycle cycle, HistoryRange range) {
    final length = _cycleService.getCycleLength(cycle);
    final average = getAverageCycleLength(profile, range);

    // true automaticallt if it's the current cycle
    // getAverageCycleLength returns null when there is no finished cycle so it's current cyle
    if (length == null || average == null) return true;

    final difference = (length - average).abs();
    return difference <= profile.averagePeriodLength;
  }
}
