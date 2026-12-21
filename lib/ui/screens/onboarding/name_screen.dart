import 'package:flutter/material.dart';
import 'package:period_tracking_app/ui/widget/app_button.dart';
import 'package:period_tracking_app/ui/widget/onboarding/onboarding_scaffold.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';

class Namescreen extends StatelessWidget {
  const Namescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      question: 'What should we call you?',
      content: TextField(
        keyboardType: TextInputType.name,
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppColors.textDark),
        decoration: InputDecoration(
          hintText: 'Enter your name...',
          hintStyle: TextStyle(color: AppColors.textDark),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: AppColors.textDark),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: AppColors.textDark),
          ),
          filled: true,
          fillColor: AppColors.innerBox,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
      bottomButton: AppButton(text: 'Next', onPressed: () {}),
    );
  }
}
