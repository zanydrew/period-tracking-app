import 'package:material_ui/material_ui.dart';


class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppbar({super.key});
   
   


  @override
  Widget build(BuildContext context) {
    return AppBar();
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  
}