import 'package:material_ui/material_ui.dart';
import 'package:period_tracking_app/ui/main_Screen.dart';

// import './screens/welcome.dart';
// import './screens/home.dart';
import '../services/localStorage_services.dart';
import '../services/cycle_service.dart';
import '../services/daily_log_service.dart';




class MyPeriodTrackingApp extends StatelessWidget { 
  final localstorage = LocalstorageServices();
  final cycleServices = CycleService();
  final logServices = DailyLogService();

   MyPeriodTrackingApp({super.key });
  // This widget is the root of your application.
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      
      // home: PageView(
      //     scrollDirection: Axis.vertical ,
      //     children: [
      //       WelcomeScreen(title: "Your Sweetest Cycle Companion"),
      //       Mainscreen()
      //     ],
      //   ),

      // home: const FirstOBSreen(),
 
      home:  Mainscreen(localstorage: localstorage , cycleServices: cycleServices, logServices: logServices, )
      
    );
  }
}
