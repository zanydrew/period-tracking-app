import 'package:flutter/material.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/ui/widget/app_button.dart';
import 'package:period_tracking_app/ui/widget/onboarding/onboarding_scaffold.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';

class NameScreen extends StatefulWidget {
  final ValueChanged<String> onNext;
  const NameScreen({super.key, required this.onNext});

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  final _nameController = TextEditingController();

  String name = "";
  bool get isNameValid => name.isNotEmpty;

  // String get messageText => isNameValid ? "" : "Please Enter Your Name";

  // Color get messageColor => isNameValid ? Colors.green : Colors.red;

  void onNameChanged(String newName) {
    setState(() {
      name = newName;
    });
  }

  void onSubmit() {
    String name = _nameController.text;

    widget.onNext(name);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      question: 'What should we call you?',
      content: TextField(
        controller: _nameController,
        onChanged: onNameChanged,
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
      // errorMessage: messageText,

      bottomButton: AppButton(
        text: 'Next',
        onPressed: onSubmit,
        isDisable: !isNameValid,
      ),
    );
  }
}
