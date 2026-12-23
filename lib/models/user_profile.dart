import 'package:period_tracking_app/models/cycle.dart';
import 'package:uuid/uuid.dart';

// composition realationship, one user can have alot of cycle

Uuid idGenerator = Uuid();

class UserProfile {
  final String id;
  final String name;
   List<Cycle>? cycles;

  // Onboarding answer at first, replaced by the average when calculated in CycleService
  int averageCycleLength;
  int averagePeriodLength;

  // Number of finished cycles since she started using the app (could be use later for compute average)
  int completedCycleCount;

  // "Remind me if my period is late".
  bool lateReminderEnabled;

  // false = show the onboarding screens, true = go to Home.
  bool onboardingCompleted;

  UserProfile({
    required this.name,
    required this.averageCycleLength,
    required this.averagePeriodLength,
     this.cycles,
    this.completedCycleCount = 0,
    this.lateReminderEnabled = true,
    this.onboardingCompleted = false,
  }) : id = idGenerator.v4();

  @override
  String toString() =>
      'UserProfile id: $id, name: $name, cycle: $averageCycleLength, '
      'period: $averagePeriodLength, cycles: ${cycles?.length}';
}
