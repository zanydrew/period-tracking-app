import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';

class CycleHistoryTile extends StatelessWidget {
  final Cycle cycle;
  final CycleService cycleService;

  const CycleHistoryTile({
    super.key,
    required this.cycle,
    required this.cycleService,
  });

  String format(DateTime date) => DateFormat('MMM d').format(date);

  @override
  Widget build(BuildContext context) {
    final endDate = cycle.cycleEndDate;
    final cycleLength = cycleService.getCycleLength(cycle);

    return HistoryCard(
      title:
          '${format(cycle.startDate)} - ${endDate == null ? 'Ongoing' : format(endDate)}',
      subtitle: cycleLength == null
          ? 'Cycle in progress'
          : 'Cycle $cycleLength days',
      badge: 'Period ${cycleService.getPeriodLength(cycle) ?? '-'} days',
    );
  }
}

class HistoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String badge;

  const HistoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.button, width: 2),
        boxShadow: const [
          BoxShadow(color: AppColors.button, offset: Offset(0, 4)),
        ],
      ),
      child: ListTile(
        title: Text(title, style: AppTextStyles.body.copyWith(fontSize: 16)),
        subtitle: Text(
          subtitle,
          style: AppTextStyles.body.copyWith(fontSize: 12),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(badge, style: AppTextStyles.body.copyWith(fontSize: 12)),
        ),
      ),
    );
  }
}
