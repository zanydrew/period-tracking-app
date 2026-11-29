import 'package:material_ui/material_ui.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';


class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppbar({super.key});
   
   


  @override
  Widget build(BuildContext context) {
    return AppBar(
   title: Text("hello"),
   backgroundColor: AppTheme.button,
   

    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);


  
}