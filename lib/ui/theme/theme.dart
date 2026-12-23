import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color highlight = Color(0xFFFFBB5C);
  static const Color button = Color(0xFFF3678A);
  static const Color background = Color(0xFFFFEBF2);
  static const Color innerBox = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF4A2233);
}

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontFamily: 'VarelaRound',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  static const TextStyle body = TextStyle(
    fontFamily: 'VarelaRound',
    fontSize: 15,
    color: AppColors.textDark,
  );
  static const TextStyle button = TextStyle(
    fontFamily: 'VarelaRound',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.innerBox,
  );
}
