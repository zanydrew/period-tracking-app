import 'package:flutter/material.dart';
import 'package:period_tracking_app/models/daily_log.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/services/daily_log_service.dart';
import 'package:period_tracking_app/ui/screens/onboarding/name_screen.dart';
import 'package:period_tracking_app/ui/screens/profile_screen.dart';
import 'package:period_tracking_app/ui/widget/buttom_navigation_bar.dart';
import 'package:period_tracking_app/ui/widget/my_app_bar.dart';

import 'theme/theme.dart';

import 'package:flutter_svg/flutter_svg.dart';

import 'screens/home_screen.dart';

List<String> icon = [
  "assets/home.svg",
  "assets/calender.svg",
  "assets/profile.svg",
];

class Mainscreen extends StatefulWidget {

  final CycleService cycleService;
  final DailyLogService dailylogService;
  const Mainscreen({super.key, required this.cycleService , required this.dailylogService});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  int _selectedIndex = 0;
  
 
  // Widget _page() {
  //   return switch (_selectedIndex) {
  //     0 => const HomeScreen(),
  //     1 => const ProfileScreen(cycleService: widget.cycleService),
  //     _ => const HomeScreen(),
  //   };
  // }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      appBar: MyAppbar(),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(cycleService: widget.cycleService  ,  logService: widget.dailylogService),
          ProfileScreen(cycleService: widget.cycleService)
        ],
        
      ),
      
          // ?  HomeScreen(cycleService: widget.cycleService  ,  logService: widget.dailylogService , )
          // : ProfileScreen(cycleService: widget.cycleService),
      bottomNavigationBar: MyNav(
        selectIndex: _selectedIndex,

        changeIndex: (newIndex) => setState(() {
          _selectedIndex = newIndex;
        }),
      ),
    );
  }
}
