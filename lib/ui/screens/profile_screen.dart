import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';

class ProfileScreen extends StatelessWidget {
  final CycleService cycleService;
  const ProfileScreen({super.key, required this.cycleService});

  Widget infoBox(Widget icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE0E9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.body.copyWith(fontSize: 12),
            ),
          ),
          Text(value, style: AppTextStyles.body.copyWith(fontSize: 11)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    UserProfile? profile = cycleService.profile;
    if (profile == null) {
      return const Center(child: Text('No profile yet.'));
    }

    Cycle? current = cycleService.getCurrentCycle(profile);
    String periodStart = current == null
        ? '-'
        : DateFormat('MM-dd-yyyy').format(current.startDate);

    return Container(
      color: AppColors.background,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Text('Period Tracker', style: AppTextStyles.heading),
            const SizedBox(height: 180),
            SvgPicture.asset('assets/profile.svg', height: 72),
            const SizedBox(height: 8),
            Text(profile.name, style: AppTextStyles.body),
            Container(
              margin: const EdgeInsets.all(18),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.button, width: 2),
              ),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Icon(Icons.calendar_month, color: AppColors.button),
                      SizedBox(width: 8),
                      Text('My Cycles', style: AppTextStyles.body),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: infoBox(
                          const Icon(
                            Icons.water_drop_outlined,
                            color: AppColors.button,
                            size: 22,
                          ),
                          'Period Length',
                          '${profile.averagePeriodLength}Days',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: infoBox(
                          SvgPicture.asset('assets/cycle.svg', height: 22),
                          'Cycle Length',
                          '${profile.averageCycleLength}Days',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  infoBox(
                    SvgPicture.asset('assets/calender.svg', height: 22),
                    'Period Start',
                    periodStart,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
