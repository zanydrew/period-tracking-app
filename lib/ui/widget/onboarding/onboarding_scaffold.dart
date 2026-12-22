import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';
import 'package:period_tracking_app/ui/widget/onboarding/question_container.dart';

class OnboardingScaffold extends StatelessWidget {
  final String? question;
  final Widget content;
  final Widget bottomButton;
  final bool showBackButton;
  final String? errorMessage;
  final VoidCallback? onBack;

  const OnboardingScaffold({
    super.key,
    required this.question,
    required this.content,
    required this.bottomButton,
    this.showBackButton = false,
    this.errorMessage,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'Period Tracker App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: AppColors.textDark,
          ),
        ),
        centerTitle: true,

        leading: showBackButton
            ? IconButton(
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
              )
            : null,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 50),

            if (question != null) QuestionsContainer(text: question!),

            const SizedBox(height: 50),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                  boxShadow: [
                    BoxShadow(color: AppColors.button, offset: Offset(0, -7)),
                    BoxShadow(color: Color(0xFFFBEF8A), offset: Offset(0, -5)),
                  ],
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 40),

                    content,
                    if (errorMessage != null) Text(errorMessage!),

                    const Spacer(),
                    bottomButton,
                    const SizedBox(height: 39),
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
