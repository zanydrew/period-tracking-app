import 'package:material_ui/material_ui.dart';
import 'package:period_tracking_app/ui/MyPeriodTrackingApp.dart';
import 'package:period_tracking_app/ui/main_Screen.dart';


void main() {
  runApp(
    MaterialApp(
      showSemanticsDebugger: false,
      home:MyPeriodTrackingApp(),
    )
  );
}
