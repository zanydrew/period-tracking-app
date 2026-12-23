import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import '../widget/common.dart';

class CycleAnalysisScreen extends StatelessWidget {
  final int selectedFilter;
  final ValueChanged<int>? onFilter;
  final List<int> lengths;
  final int average, shortest, longest;

  const CycleAnalysisScreen({
    super.key,
    this.selectedFilter = 1,
    this.onFilter,
    this.lengths = const [37, 39, 31, 31, 32],
    this.average = 31,
    this.shortest = 28,
    this.longest = 38,
  });

  @override
  Widget build(BuildContext context) => SheetScaffold(
    title: 'Analyze Cycle Pattern',
    children: [
      Text('Personal Cycle Insights', style: ts(15)),
      const SizedBox(height: 14),
      FilterChips(labels: const ['Last 3 Months', 'Last 6 Months'], selected: selectedFilter, onSelected: onFilter),
      const SizedBox(height: 14),
      Container(
        height: 190,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: const Color(0xFFF7F7F7), borderRadius: BorderRadius.circular(14)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Static rule copied from the mock-up: over 38 days is outside range.
            for (final d in lengths)
              Container(
                width: 32,
                height: (d * 3.5).clamp(30, 160).toDouble(),
                padding: const EdgeInsets.only(top: 6),
                decoration: BoxDecoration(
                  color: d > 38 ? AppColors.highlight : rose,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('$d\ndays', textAlign: TextAlign.center, style: ts(9, Colors.white)),
              ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          _stat(average, 'Average'),
          const SizedBox(width: 10),
          _stat(shortest, 'Shortest'),
          const SizedBox(width: 10),
          _stat(longest, 'Longest'),
        ],
      ),
    ],
  );

  Widget _stat(int value, String label) => Expanded(
    child: OutlinedCard(
      child: Column(children: [Text('$value', style: ts(16)), Text(label, style: ts(12))]),
    ),
  );
}
