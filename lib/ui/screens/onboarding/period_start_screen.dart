import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';
import 'package:period_tracking_app/ui/widget/app_button.dart';
import 'package:period_tracking_app/ui/widget/onboarding/onboarding_scaffold.dart';
import 'package:table_calendar/table_calendar.dart';

class PeriodStartScreen extends StatefulWidget {
  final ValueChanged<DateTime> onNext;
  final VoidCallback onBack;
  const PeriodStartScreen({
    super.key,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<PeriodStartScreen> createState() => _PeriodStartScreenState();
}

class _PeriodStartScreenState extends State<PeriodStartScreen> {
  // DateTime focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  void onSubmit() {
    widget.onNext(_selectedDay);
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      question: 'When did your previous\nperiod start?',
      showBackButton: true,
      onBack: widget.onBack,
      content: Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.innerBox,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.textDark),
        ),
        child: TableCalendar(
          focusedDay: _selectedDay,
          firstDay: DateTime(2020),
          lastDay: DateTime.now(),

          // apply the date that user selected to our own variable, use setState() for flutter to rebuilt the widget whenever the variable change
          onDaySelected: (selected, focused) {
            setState(() {
              _selectedDay = selected;
            });
          },

          selectedDayPredicate: (day) {
            return isSameDay(_selectedDay, day);
          },

          startingDayOfWeek: StartingDayOfWeek.monday,
          daysOfWeekVisible: true,

          calendarStyle: const CalendarStyle(
            outsideDaysVisible: false,

            // Selected date
            selectedDecoration: BoxDecoration(
              color: Colors.transparent,
              shape: BoxShape.circle,
              border: Border.fromBorderSide(
                BorderSide(color: AppColors.textDark, width: 1),
              ),
            ),

            selectedTextStyle: TextStyle(
              color: AppColors.textDark,
              fontWeight: FontWeight.w500,
            ),

            defaultTextStyle: TextStyle(color: AppColors.textDark),

            weekendTextStyle: TextStyle(color: AppColors.textDark),
          ),

          headerStyle: const HeaderStyle(
            formatButtonVisible: false,
            titleCentered: false,

            leftChevronIcon: Icon(Icons.chevron_left, color: AppColors.button),

            rightChevronIcon: Icon(
              Icons.chevron_right,
              color: AppColors.button,
            ),

            titleTextStyle: TextStyle(
              color: AppColors.button,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          daysOfWeekStyle: const DaysOfWeekStyle(
            weekdayStyle: TextStyle(
              color: AppColors.textDark,
              fontWeight: FontWeight.bold,
            ),
            weekendStyle: TextStyle(
              color: AppColors.textDark,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      bottomButton: AppButton(text: 'Next', onPressed: onSubmit),
    );
  }
}
