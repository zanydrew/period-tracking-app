import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import '../widget/common.dart';

typedef HistoryItem = ({String range, int cycleDays, int periodDays});

const _sample = (range: 'Sep 15 - Oct 13', cycleDays: 29, periodDays: 5);

class CycleHistoryScreen extends StatelessWidget {
  final int selectedFilter;
  final ValueChanged<int>? onFilter;
  final List<HistoryItem> items;

  const CycleHistoryScreen({
    super.key,
    this.selectedFilter = 0,
    this.onFilter,
    this.items = const [_sample, _sample, _sample, _sample, _sample, _sample],
  });

  @override
  Widget build(BuildContext context) => SheetScaffold(
    title: 'Cycle History',
    children: [
      FilterChips(labels: const ['All', 'Last 3 Months', 'Last 6 Months'], selected: selectedFilter, onSelected: onFilter),
      const SizedBox(height: 16),
      _row('Current Cycle', 'Started Oct 14', 'On Day 1', AppColors.highlight),
      Text('2026', style: ts(14)),
      const SizedBox(height: 12),
      for (final c in items)
        _row(c.range, 'Cycle ${c.cycleDays} days', 'Period ${c.periodDays} days', rose),
    ],
  );

  Widget _row(String title, String subtitle, String badge, Color color) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: OutlinedCard(
      color: color,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(title, style: ts(14)), const SizedBox(height: 4), Text(subtitle, style: ts(11))],
            ),
          ),
          Chip(label: Text(badge, style: ts(11)), backgroundColor: AppColors.background, side: BorderSide.none),
        ],
      ),
    ),
  );
}
