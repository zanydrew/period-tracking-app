import 'dart:core';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/daily_log.dart';
import 'package:period_tracking_app/utils/date_utils.dart';
import 'package:period_tracking_app/models/user_profile.dart';





Cycle c1 = Cycle(startDate: DateTime.now());
Cycle c2= Cycle(startDate: DateTime.now());

UserProfile user = UserProfile(name: "ketima", averageCycleLength: 23, averagePeriodLength: 23 , cycles: [
c1
]);



// List<Cycle> userCycles(UserProfile profile) {
//   return profile.cycles;
// }


// UserProfile createUserProfile({
//   required String name,
//   required int averageCycleLength,
//   required int averagePeriodLength,
//   int completedCycleCount = 0,
//   bool lateReminderEnabled = true,
//   bool onboardingCompleted = false,
// }) {
//   return UserProfile(

//     name: name,
//     averageCycleLength: averageCycleLength,
//     averagePeriodLength: averagePeriodLength,
//     completedCycleCount: completedCycleCount,
//     lateReminderEnabled: lateReminderEnabled,
//     onboardingCompleted: onboardingCompleted,
//   );
// }
// Cycle createCycle({
//   required String id,
//   required DateTime startDate,
//   DateTime? periodEndDate,
//   DateTime? cycleEndDate,
//   bool periodEndEstimated = false,
// }) {
//   return Cycle(
//     startDate: startDate,
//     periodEndDate: periodEndDate,
//     cycleEndDate: cycleEndDate,
//     periodEndEstimated: periodEndEstimated,
//   );
// }



