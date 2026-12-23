// import 'package:period_tracking_app/data/cycles.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/utils/date_utils.dart';

enum HistoryRange {
  all('All'),
  last3Months('Last 3 months'),
  last6Months('Last 6 months');

  final String label;

  const HistoryRange(this.label);
}

class CycleService {
  UserProfile? profile;
  final DateTime _today = dateOnly(DateTime.now());

  static const int maxPeriodDays = 7;

  // Lookups

  Cycle? findCycleById(UserProfile profile, String id) {
    for (final c in profile.cycles) {
      if (c.id == id) return c;
    }
    return null;
  }

  Cycle? findCycleOnDate(UserProfile profile, DateTime date) {
    for (final c in profile.cycles) {
      if (!dateOnly(date).isBefore(c.startDate) &&
          (c.cycleEndDate == null ||
              !dateOnly(date).isAfter(c.cycleEndDate!))) {
        return c;
      }
    }
    return null;
  }

  int? getPeriodLength(Cycle c) => c.periodEndDate == null
      ? null
      : daysBetween(c.startDate, c.periodEndDate!) + 1;

  /// Total days, counting the first and last day, null for the current cycle.
  int? getCycleLength(Cycle c) => c.cycleEndDate == null
      ? null
      : daysBetween(c.startDate, c.cycleEndDate!) + 1;

  Cycle? getCurrentCycle(UserProfile? profile) {
    for (final c in profile!.cycles) {
      if (c.isCurrent) return c;
    }
    return null;
  }

  /// Cycles that have ended
  List<Cycle> getFinishedCycles(UserProfile profile) =>
      profile.cycles.where((c) => !c.isCurrent).toList();

  // Day of the cycle (use in show cycle history)
  int getDayOfCycle(Cycle c, DateTime today) =>
      daysBetween(c.startDate, today) + 1;

  // use in "Day 1 Of Your Period" banner
  int? getDayOfPeriod(Cycle c, DateTime today) {
    // use getDayOfCycle instead if period length becasue the day is ongoing everyday
    final d = getDayOfCycle(c, today);
    // pre-condition: null if the period hasn't start yet

    if (dateOnly(today).isBefore(dateOnly(c.startDate))) {
      return null;
    }

    // null if the period already ended
    if (c.periodEndDate != null &&
        dateOnly(today).isAfter(dateOnly(c.periodEndDate!))) {
      return null;
    }

    if (d < 1 || d > maxPeriodDays) {
      return null;
    }

    return d;
  }

  void _addCycle(UserProfile profile, Cycle cycle) {
    profile.cycles.add(cycle);
  }

  List<Cycle> getCycleHistory(UserProfile profile, HistoryRange range) {
    final dateFilter = historyRange(range);
    final history = <Cycle>[];
    if(dateFilter!=null){
       for (final cycle in profile.cycles) {
      final inRangeFilter =cycle.cycleEndDate != null &&  cycle.startDate.isBefore(dateFilter);
      if (inRangeFilter) {
        history.add(cycle);
      }
    }

    }else{
      for(final cycle in profile.cycles){
        history.add(cycle);
      }
    }
   
    return history;
  }

  // the filter range
  // if null = all
  DateTime? historyRange(HistoryRange range) {
    final now = _today;
    if (range == HistoryRange.last3Months) {
      return DateTime(now.year, now.month - 3, now.day);
    }
    if (range == HistoryRange.last6Months) {
      return DateTime(now.year, now.month - 6, now.day);
    }
   
    return null;
  }

  // Onboarding screen: creates the profile and first cycle.
  /// Preconditions:
  /// - name not empty
  /// - Period start date not in the future;
  /// period length >= 1; cycle length >= period length.

  UserProfile completeOnboarding({
    required String name,
    required DateTime lastPeriodStart,
    required int periodLength,
    required int cycleLength,
    
  }) {
    final start = dateOnly(lastPeriodStart);
    if (name.trim().isEmpty) {
      throw Exception('Please enter your name.');
    }
    if (start.isAfter(_today)) {
      throw Exception('The previous period cannot start in the future.');
    }
    if (periodLength < 1) {
      throw Exception('Period length must be at least 1 day.');
    }
    if (cycleLength < periodLength) {
      throw Exception(
        'Cycle length must be at least as long as the period length.',
      );
    }

final endDate = dateOnly(start.add(Duration(days: periodLength - 1)));

    final profile = UserProfile(
      name: name,
      averageCycleLength: cycleLength,
      averagePeriodLength: periodLength,
      onboardingCompleted: true,
    );
    _addCycle(profile, Cycle(startDate: start, periodEndDate: endDate , periodEndEstimated: true));
    return profile;
  }

  // Use in "Period Starts: Yes" Button
  // Description: opens a new cycle, closes the current cycle and refreshes the profile averages
  // Involves profile + both cycles

  // Preconditions: date (default today) not after the start of the current cycle (becasue period is in a cycle)

  Cycle startPeriod(UserProfile profile) {
    final today = _today;
    final current = getCurrentCycle(profile);
    if (current != null && current.startDate == today) return current;
    if (current != null && today.isBefore(current.startDate)) {
      throw Exception(
        'The new period must start after the current cycle began.',
      );
    }

    final newCycle = Cycle(startDate: today);

    // close the old cycle
    if (current != null) {
      final actualEndDate = today.add(Duration(days: -1));
      // set its end date
      current.cycleEndDate = actualEndDate;
    }

    _addCycle(profile, newCycle);
    recalculateProfile(profile);
    return newCycle;
  }

  // Used when "Period ended" Button to set periodEndDate
  //  Description: Sets the last bleeding day of the current cycle

  // Preconditions:
  // - a current cycle exists
  // - date (default today) not in the future and not before the period started.
  Cycle endPeriod(UserProfile profile) {
    final today = _today;
    final current = getCurrentCycle(profile);
    if (current == null) {
      throw Exception('There is no cycle in progress.');
    }
    if (current.periodEndDate != null) {
      throw Exception('This period has already ended.');
    }
    if (today.isBefore(current.startDate)) {
      throw Exception('A period cannot end before it started.');
    }

    final estimatedDate = current.startDate.add(
      Duration(days: maxPeriodDays - 1),
    );
    if (today.isAfter(estimatedDate)) {
      current.periodEndDate = estimatedDate;
      current.periodEndEstimated = true;
    } else {
      current.periodEndDate = today;
      current.periodEndEstimated = false;
    }

    return current;
  }

  // update Profile once the averages have been updated
  void recalculateProfile(UserProfile profile) {
    final finished = getFinishedCycles(profile);
    profile.completedCycleCount = finished.length;

    final cycleLengths = finished
        .map((c) => getCycleLength(c)!)
        .toList(); // get the list of cycle lengths in all the finished cycles
    if (cycleLengths.isNotEmpty) {
      profile.averageCycleLength = calculateAverage(cycleLengths);
    }

    // get the list of period lengths in all the finished cycles
    final periodLengths = finished
        .where(
          (c) => getPeriodLength(c) != null && !c.periodEndEstimated,
        ) // not get the estimate ones
        .map((c) => getPeriodLength(c)!)
        .toList();
    if (periodLengths.isNotEmpty) {
      profile.averagePeriodLength = calculateAverage(periodLengths);
    }
  }

  int calculateAverage(List<int> values) =>
      (values.reduce((a, b) => a + b) / values.length).round();
}
