import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
import 'package:period_tracking_app/ui/widget/app_button.dart';
import 'package:period_tracking_app/ui/widget/onboarding/onboarding_scaffold.dart';

class CycleLengthScreen extends StatefulWidget {
  final ValueChanged<int> onNext;
  final VoidCallback onBack;
  const CycleLengthScreen({
    super.key,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<CycleLengthScreen> createState() => _CycleLengthScreenState();
}

class _CycleLengthScreenState extends State<CycleLengthScreen> {
  static const int _minDays = 7;
  static const int _maxDays = 90;

  final List<int> _values = [for (var i = _minDays; i <= _maxDays; i++) i];

  // Tracks which item is at the center in the wheel
  late final FixedExtentScrollController _controller;

  // The currently chosen value, update when user scrolls
  int _selectedDays = 30;

  void onSubmit() {
    widget.onNext(_selectedDays);
  }

  @override
  void initState() {
    super.initState();
    // Find which position _selectedDays sits at in the list, and if that lookup ever fails, safely fall back to a valid position instead of crashing
    final startIndex = _values
        .indexOf(_selectedDays)
        .clamp(0, _values.length - 1);
    _controller = FixedExtentScrollController(initialItem: startIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      question: 'How long is your cycle?',
      showBackButton: true,
      onBack: widget.onBack,
      content: SizedBox(
        height: 250,
        child: ListWheelScrollView.useDelegate(
          itemExtent: 56, // its height
          diameterRatio: 1.4,
          physics: const FixedExtentScrollPhysics(),
          onSelectedItemChanged: (index) {
            setState(() {
              _selectedDays = _values[index];
            });
          },
          childDelegate: ListWheelChildBuilderDelegate(
            childCount: _values.length,
            builder: (context, index) {
              final selected =
                  _controller.hasClients && _controller.selectedItem == index;

              return Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 6,
                  ),
                  decoration: selected
                      ? BoxDecoration(
                          border: Border.all(color: Color(0xff4F1D29)),
                          borderRadius: BorderRadius.circular(24),
                        )
                      : null,
                  child: Text(
                    '${_values[index]}',
                    style: TextStyle(
                      fontSize: selected ? 22 : 15,
                      color: Color(0xFF4A2233),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      bottomButton: AppButton(text: 'Done', onPressed: onSubmit),
    );
  }
}
