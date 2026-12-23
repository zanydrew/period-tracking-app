// import 'package:material_ui/material_ui.dart';
// import 'package:period_tracking_app/ui/screens/cycle_analysis.dart';
// import 'package:period_tracking_app/ui/screens/cycle_history.dart';
// import 'package:period_tracking_app/ui/theme/theme.dart';
// import '../screens/today_logs.dart';

// List<String> icon = [
//   "assets/home.svg",
//   "assets/calender.svg",
//   "assets/profile.svg",
// ];

// class HomeScreen extends StatefulWidget {
//   final CycleServices ;
//   final logServices;
//   const HomeScreen({super.key , required this.CycleServices , required this.logServices});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {

//   void toHistory(){
//      Navigator.push(context,  MaterialPageRoute(
//         builder: (context) => const CycleHistoryScreen(),
//       ),);

//   }

// void toAnalysis(){
//  Navigator.push(context,  MaterialPageRoute(
//         builder: (context) => const CycleAnalysisScreen(),
//       ),);  }

// void toDailyLog(){
//  Navigator.push(context,  MaterialPageRoute(
//         builder: (context) => const TodayLogsScreen(),
//       ),);  }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//          children: [
//           Container(width: 300, height: 100,
//           decoration: BoxDecoration(
//             color:  AppColors.button,
//             borderRadius: BorderRadius.all(Radius.circular(30)),),
//             child: Text("test")
            
//             ,),
            
//           Container(height: 50 , width: 300, child: ListTile(leading: Text("Period Start?" ), trailing: ElevatedButton(onPressed: (){}, child: Text("yes") ), tileColor: Colors.amber,)),
//           ElevatedButton(onPressed: toHistory, child: Text('Show History')),
//           ElevatedButton(onPressed: toAnalysis, child: Text('Show Analysis')),
//           ElevatedButton(onPressed: toDailyLog, child: Text('Show DailyLog'))


//          ],
//       ),
//     );
//   }
// }

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:period_tracking_app/models/cycle.dart';
import 'package:period_tracking_app/models/prediction.dart';
import 'package:period_tracking_app/models/user_profile.dart';
import 'package:period_tracking_app/services/cycle_service.dart';
import 'package:period_tracking_app/services/daily_log_service.dart';
import 'package:period_tracking_app/ui/screens/cycle_analysis.dart';
import 'package:period_tracking_app/ui/screens/cycle_history.dart';
import 'package:period_tracking_app/ui/screens/today_logs.dart';
import 'package:period_tracking_app/ui/theme/theme.dart';
import 'package:period_tracking_app/ui/widget/common.dart';
import '../../data/cycles.dart';
import '../../services/prediction_service.dart';
import '../../models/daily_log.dart';

enum HomeStatus { upcoming, ongoing, late }

class HomeScreen extends StatefulWidget {
  // Optional for now, so `const HomeScreen()` still works in mainScreen.
  final CycleService cycleService;
  final DailyLogService logService;

  const HomeScreen({super.key, required this.cycleService  , required  this.logService});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Sample values. Replace these with your own state.
  HomeStatus status = HomeStatus.upcoming;
  DailyLog? myLog ;

  




  
  final predictService = PredictionService();

  String name = user.name;
  void _open(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));



  void toHistory() => _open(const CycleHistoryScreen());
  void toAnalysis() => _open(const CycleAnalysisScreen());
  void toDailyLog()  async =>{
        myLog = await Navigator.push(context, MaterialPageRoute(builder: (_)=> TodayLogsScreen( )))
     
  };

  Cycle? getCurrentCycle (UserProfile profile){
    Cycle? current =  widget.cycleService.getCurrentCycle(user);

    return current;
  }

  int getPeriodCount(){
    Cycle? current = widget.cycleService.getCurrentCycle(user);
    DateTime today = DateTime.now();
    int? number = widget.cycleService.getDayOfPeriod( current!, today);

    return number!;

  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 110),
        children: [
          _header(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                if(status == HomeStatus.upcoming) SizedBox() else
                _logsCard(myLog),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _tile('Cycle History', 'assets/cycle.svg', toHistory)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() => Container(
    padding: EdgeInsets.fromLTRB(20, MediaQuery.paddingOf(context).top + 16, 20, 28),
    decoration: const BoxDecoration(
      color: blush,
      borderRadius: BorderRadius.vertical(bottom: Radius.elliptical(200, 36)),
    ),
    child: Column(
      children: [
       
        Stack(
          children: [
            // Drawn first so the banner overlaps the mascot.
            Positioned(
              right: 0,
              top: 12,
              child: SvgPicture.asset('assets/logo.svg', width: 120),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 96,
                  child: Align(
                    alignment: const Alignment(-0.7, 0.4),
                    child: Text('Hey, $name', style: ts(19)),
                  ),
                ),
                _banner(),
                const SizedBox(height: 14),
                _periodButton(),
              ],
            ),
          ],
        ),
      ],
    ),
  );
 

DateTime getNextDate(){
  Prediction? predict = predictService.predictNext(user);
  DateTime date = predict!.predictionStart;
  return date;
}


  Widget _banner() {
    final text = switch (status) {
      HomeStatus.upcoming => 'Your Period Starts in ${ getNextDate().day} Days',
      HomeStatus.ongoing => 'Day ${getPeriodCount() } Of Your Period',
      HomeStatus.late => 'Your Period is ${getPeriodCount()}} Days Lte',
    };
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFF9EF8F),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.textDark),
      ),
      child: Container(
        height: 68,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const ShapeDecoration(
          color: Colors.white,
          shape: BeveledRectangleBorder(
            side: BorderSide(color: AppColors.textDark),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(16)),
          ),
        ),
        child: FittedBox(child: Text(text, style: ts(18))),
      ),
    );
  }

  void onPeriodStart(){
    setState(() {
      widget.cycleService.startPeriod(user);
      status = HomeStatus.ongoing;
    });
  }

 void onPeriodEnd(){
    setState(() {
      widget.cycleService.endPeriod(user);
      status = HomeStatus.upcoming;
    });
  }


  Widget _periodButton() => OutlinedCard(
    child: Row(
      children: [
        const SizedBox(width: 10),
        Text(status == HomeStatus.ongoing ? 'Period Ends' : 'Period Starts', style: ts(15)),
        const Spacer(),
        FilledButton(
          onPressed: status == HomeStatus.upcoming ? onPeriodStart : onPeriodEnd , // your start / end period logic
          style: FilledButton.styleFrom(
            backgroundColor: rose,
            minimumSize: const Size(68, 30),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          ),
          child: Text('Yes', style: ts(12, Colors.white)),
        ),
      ],
    ),
  );

  Widget _logsCard(DailyLog? logs) {
    const dir = 'assets/menstrualLogs';
   
    return OutlinedCard(
      onTap: toDailyLog,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text("Today's Menstrual Logs", style: ts(15)),
              const Spacer(),
              const Icon(Icons.chevron_right, color: rose),
            ],
          ),
          const SizedBox(height: 12),
          if (status == HomeStatus.ongoing)
            Row(
              children: [
                  Expanded(child: AssetIcon(asset: '$dir/${logs!.flow?.assetPath}.svg', label:'${logs.flow?.label}')),
                  Expanded(child: AssetIcon(asset: '$dir/${logs.bloodColor?.assetPath}.svg', label:'${logs.bloodColor?.label}')),
                  Expanded(child: AssetIcon(asset: '$dir/${logs.cramps?.assetPath}.svg', label:'${logs.cramps?.label}')),
                  for(var i in logs.moods!) Expanded(child: AssetIcon(asset: '$dir/${i.assetPath}.svg', label:'${i.label}?')),
                  for(var i in logs.bodySymptoms!) Expanded(child: AssetIcon(asset: '$dir/${i.assetPath}.svg', label:'${i.label}?')),

              ],
            )
          else
            Align(
              alignment: Alignment.centerLeft,
              child: CustomPaint(
                painter: _DashedBox(),
                child: const SizedBox.square(
                  dimension: 56,
                  child: Icon(Icons.add, color: AppColors.textDark),
                ),
              ),
            ),
          const SizedBox(height: 10),
          Center(
            child: SizedBox(
              width: 140,
              child: PinkButton(
                status == HomeStatus.ongoing ? 'Edit Logs' : 'Add Logs',
                onPressed: toDailyLog,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile(String title, String asset, VoidCallback onTap) => OutlinedCard(
    onTap: onTap,
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(title, style: ts(14)),
              ),
            ),
            const Icon(Icons.chevron_right, color: rose, size: 18),
          ],
        ),
        SizedBox(height: 80, child: Center(child: SvgPicture.asset(asset, height: 56))),
        PinkButton('View All Cycle History', onPressed: onTap),
      ],
    ),
  );
}

class _DashedBox extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.textDark
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(12)));
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 8) {
        canvas.drawPath(metric.extractPath(d, d + 4), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBox oldDelegate) => false;
}