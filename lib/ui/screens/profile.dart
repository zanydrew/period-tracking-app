import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import '../widget/common.dart';

class ProfileScreen extends StatelessWidget {
  final String name;
  final int periodLength, cycleLength;
  final String periodStart;

  const ProfileScreen({
    super.key,
    this.name = 'Zanie',
    this.periodLength = 5,
    this.cycleLength = 28,
    this.periodStart = '10-30-2026',
  });

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.only(bottom: 110),
    children: [
      Container(
        color: blush,
        padding: EdgeInsets.fromLTRB(20, MediaQuery.paddingOf(context).top + 20, 20, 24),
        child: Column(
          children: [
            Text('Period Tracker', style: ts(15)),
            const SizedBox(height: 80),
            SvgPicture.asset('assets/profile.svg', width: 72),
            const SizedBox(height: 6),
            Text(name, style: ts(14)),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(16),
        child: OutlinedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('My Cycles', style: ts(14)),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: _info(Icons.water_drop_outlined, 'Period Length', '$periodLength Days')),
                  const SizedBox(width: 8),
                  Expanded(child: _info(Icons.autorenew, 'Cycle Length', '$cycleLength Days')),
                ],
              ),
              const SizedBox(height: 8),
              _info(Icons.event, 'Period Start', periodStart),
            ],
          ),
        ),
      ),
    ],
  );

  Widget _info(IconData icon, String label, String value) => Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(10)),
    child: Row(
      children: [
        Icon(icon, size: 16, color: rose),
        const SizedBox(width: 4),
        Expanded(child: Text(label, style: ts(11))),
        Text(value, style: ts(10)),
      ],
    ),
  );
}
