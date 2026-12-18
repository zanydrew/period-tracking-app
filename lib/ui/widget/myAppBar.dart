import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';


String bg = "assets/appBarBg.svg";

class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppbar({super.key});
   
   


  @override
  Widget build(BuildContext context) {
    return AppBar(
      // backgroundColor: Colors.transparent,
     flexibleSpace: SvgPicture.asset(bg , fit: BoxFit.cover,),


    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);


  
}