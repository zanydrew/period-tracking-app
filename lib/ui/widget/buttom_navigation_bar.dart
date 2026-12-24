import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';

class MyNav extends StatelessWidget {
  final int selectIndex;
  final ValueChanged<int> changeIndex;
  const MyNav({
    super.key,
    required this.selectIndex,
    required this.changeIndex,
  });

  static const List<String> _icons = [
    'assets/home.svg',
    'assets/calender.svg',
    'assets/profile.svg',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: AppColors.button, width: 2.5),
          ),
          // decoration: ShapeDecoration(
          //   color: Colors.white,
          //   shape: RoundedRectangleBorder(
          //     borderRadius: BorderRadius.circular(50),
          //   ),
          //   shadows: [
          //     BoxShadow(
          //       color: Colors.black.withValues(alpha: 0.12),
          //       blurRadius: 16,
          //       offset: const Offset(0, 6),
          //     ),
          //   ],
          // ),
          child: ClipRRect(
            child: NavigationBar(
              height: 62,
              selectedIndex: selectIndex,
              onDestinationSelected: changeIndex,
              backgroundColor: Colors.transparent,
              labelBehavior:
                  NavigationDestinationLabelBehavior.onlyShowSelected,
              destinations: [
                NavigationDestination(
                  icon: SvgPicture.asset(_icons[0], height: 25, width: 25),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: SvgPicture.asset(_icons[2], height: 25, width: 25),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
