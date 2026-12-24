import 'package:flutter/material.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isDisable;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isDisable = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isDisable ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.button,
        disabledBackgroundColor: AppColors.disable,
        disabledForegroundColor: AppColors.innerBox,
        textStyle: TextStyle(fontSize: 16),
        foregroundColor: AppColors.innerBox,
        side: BorderSide(color: AppColors.textDark),
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      ),
      child: Text(text),
    );
  }
}
