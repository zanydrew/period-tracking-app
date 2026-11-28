import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';
import 'package:flutter_svg/flutter_svg.dart';


// List<String> images = [
//   "assets/w4-s2/bird.jpg",
//   "assets/w4-s2/bird2.jpg",
//   "assets/w4-s2/insect.jpg",
//   "assets/w4-s2/girl.jpg",
//   "assets/w4-s2/man.jpg",
// ];

String logo = "assets/logo.svg";
String pullUp = "assets/pullUp.svg";
class WelcomeScreen extends StatelessWidget {
  final String title ;
  const WelcomeScreen({super.key , required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
    body: Container(
      height:  double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
          transform: GradientRotation(90),
          colors: [
         AppTheme.button,
         AppTheme.background,
         AppTheme.button
        ] )
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome to"),
            SvgPicture.asset(logo),
            //logo charector
            Text(title),
            SizedBox(height: 100,),
            SvgPicture.asset(pullUp , height: 30, width: 30,),
            Text("Pull Up")
          ],
        ),
      ),
    ),
    );
  }
}