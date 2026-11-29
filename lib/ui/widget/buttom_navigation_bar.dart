


import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyNav extends StatelessWidget {
  
final int selectIndex ;
final ValueChanged<int> changeIndex;
  const MyNav({
    super.key,
   required this.selectIndex,
   required this.changeIndex
  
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Container(
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30)
            ),
            shadows: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: NavigationBar(
              height: 68, 
              selectedIndex: selectIndex,
              onDestinationSelected: changeIndex,
              backgroundColor: Colors.transparent, 
              labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
              destinations: [
                NavigationDestination(
                  icon: SvgPicture.asset(
                    _icons[0],
                  ),
              
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: SvgPicture.asset(
                    _icons[1],
                  ),
             
                  label: 'Calendar',
                ),
                NavigationDestination( icon: SvgPicture.asset( _icons[2], ),
             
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

