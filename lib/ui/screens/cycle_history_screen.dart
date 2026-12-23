import 'package:flutter/material.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:period_tracking_app/ui/widget/cycle_history_tile.dart';
import 'package:intl/intl.dart';

class CycleHistoryScreen extends StatefulWidget {
  final CycleService cycleService;
  const CycleHistoryScreen({super.key, required this.cycleService});

  @override
  State<CycleHistoryScreen> createState() => _CycleHistoryScreenState();
}

class _CycleHistoryScreenState extends State<CycleHistoryScreen> {
  HistoryRange range = HistoryRange.all;

  


 
  void onBack() {
    Navigator.pop(context);
  }


  Widget filterButton(HistoryRange newRange) {
    return TextButton(
      onPressed: () => onRangeChange(newRange),
      style: TextButton.styleFrom(
        backgroundColor: range == newRange
            ? AppColors.button
            : const Color(0xFFE8EAEA),
        foregroundColor: range == newRange ? Colors.white : AppColors.textDark,
      ),
      child: Text(newRange.label),
    );
  }
 void onRangeChange(HistoryRange? newRange) {
    setState(() {
      range = newRange ?? range;
      print(widget.cycleService.profile?.cycles.length);
    });
  }

  Widget get content {
    Widget content = const Center(child: Text('No cycle history yet.'));
    UserProfile? profile = widget.cycleService.profile;
    if (profile == null) {
      return content;
    }
    List<Cycle> history = widget.cycleService
        .getCycleHistory(profile, range)
        .toList();
    return ListView(
      children: [
        if (history.isEmpty) const Center(child: Text('No cycle history yet.')),
        for (int i = 0; i < history.length; i++) ...[
          CycleHistoryTile(
            cycle: history[i],
            cycleService: widget.cycleService,
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'Cycle History',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: AppColors.textDark,
          ),
        ),
        centerTitle: true,

        leading: IconButton(
          onPressed: onBack,
          icon: SvgPicture.asset(
            'assets/arrow_left.svg',
            height: 18,
            width: 18,
          ),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            shape: const CircleBorder(
              side: BorderSide(color: AppColors.textDark),
            ),
            // side: const BorderSide(color: Color(0xff4F1D29)),
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 10),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                  boxShadow: [
                    BoxShadow(color: AppColors.button, offset: Offset(0, -7)),
                    BoxShadow(color: Color(0xFFFBEF8A), offset: Offset(0, -5)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 12,
                      children: [
                        for (final item in HistoryRange.values)
                          filterButton(item),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Expanded(child: content),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
