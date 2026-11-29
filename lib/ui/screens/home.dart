import 'package:material_ui/material_ui.dart';
import 'package:period_tracking_app/ui/widget/myAppBar.dart';
import '../theme/theme.dart';
import 'package:flutter_svg/flutter_svg.dart';


List<String> icon = [
  "assets/home.svg",
   "assets/calender.svg",
  "assets/profile.svg",

];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
          decoration: BoxDecoration(
            color: AppTheme.background
          ),
      
    );
  }
} 