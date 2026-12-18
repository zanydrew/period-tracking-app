import 'package:material_ui/material_ui.dart';
import 'package:period_tracking_app/ui/mainScreen.dart';
import 'package:period_tracking_app/ui/widget/myAppBar.dart';
import './screens/welcome.dart';
import './screens/home.dart';


class MyPeriodTrackingApp extends StatelessWidget {
  const MyPeriodTrackingApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      
      home: PageView(
          scrollDirection: Axis.vertical ,
          children: [
            WelcomeScreen(title: "Your Sweetest Cycle Companion"),
            Mainscreen()
          ],
        ),

      
      
    );
  }
}
