import 'package:material_ui/material_ui.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/services/daily_log_service.dart';
import 'package:period_tracking_app/services/localStorage_services.dart';

import 'screens/home.dart';
import 'screens/profile.dart';
import 'theme/theme.dart';
import 'widget/buttom_navigation_bar.dart';

class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key , required this.cycleServices , required this.localstorage, required this.logServices});
  final LocalstorageServices localstorage ;
  final CycleService cycleServices;
  final DailyLogService logServices ;
  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  
  int _selectedIndex =0;
  
  Widget _page() {
    return switch (_selectedIndex) {
      0 =>  HomeScreen(cycleService:  widget.cycleServices , logService: widget.logServices,),
      1 => const ProfileScreen(),  
      _ =>  HomeScreen(cycleService: widget.cycleServices , logService: widget.logServices,), 
    };
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.background,
      body: _page(),
      bottomNavigationBar:MyNav(
      selectIndex : _selectedIndex,
      changeIndex: (newIndex) => setState(() {
        
      _selectedIndex = newIndex;
      }),
      
      )
    );
  }
} 