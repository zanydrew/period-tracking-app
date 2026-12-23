
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import '../../models/daily_log.dart';
import '../widget/common.dart';

const _dir = 'assets/menstrualLogs';

class TodayLogsScreen extends StatefulWidget {
  const TodayLogsScreen({super.key});

  @override
  State<TodayLogsScreen> createState() => _TodayLogsScreenState();
}



class _TodayLogsScreenState extends State<TodayLogsScreen> {
  FlowLevel? _flow = FlowLevel.medium;
  BloodColor? _bloodColor;
  CrampLevel? _cramps;
  final Set<Mood> _moods = {};
  final Set<BodySymptom> _symptoms = {};

  // No initState() needed!


void onSave (BuildContext context){
 DailyLog log = DailyLog(date: DateTime.now() ,flow : _flow , bloodColor: _bloodColor,cramps: _cramps,moods: _moods, bodySymptoms :_symptoms);

  Navigator.pop(context , log);


  print(log);
}



  @override
  Widget build(BuildContext context) => SheetScaffold(
    title: "Today's Menstrual Logs",
    children: [
      _section('Blood Flow', FlowLevel.values, (value)=> setState(() {
        _flow = value;
      }), {_flow}, const [
        ('spotting', 'bloodFlow/Spotting'),
        ('little', 'bloodFlow/Little'),
        ('medium', 'bloodFlow/Medium'),
        ('large', 'bloodFlow/Large'),
        ('heavy', 'bloodFlow/Heavy'),
      ]),
      _section('Blood Colour', BloodColor.values,  (value)=> setState(() {
        _bloodColor = value;
      }),{_bloodColor}, const [
        ('light Red', 'bloodColor/LightRed'),
        ('bright Red', 'bloodColor/BrightRed'),
        ('dark Red', 'bloodColor/DarkRed'),
        ('brown', 'bloodColor/Brown'),
        ('black', 'bloodColor/B'),
      ]),
      _section('Menstrual Cramps', CrampLevel.values, (value)=>setState(() {
         _cramps = value;
      }), {_cramps}, const [
        ('none', 'menstrualCramps/Group'),
        ('rarely', 'menstrualCramps/Group-1'),
        ('slightly', 'menstrualCramps/Group-4'),
        ('very', 'menstrualCramps/Group-2'),
        ('extremely', 'menstrualCramps/Group-3'),
      ]),
      _section('Mood', Mood.values, (value) => setState(() {
          _moods.contains(value) ? _moods.remove(value) : _moods.add(value);
        }),_moods
      
      
      , const [
        ('calm', 'mood/Group'),
        ('happy', 'mood/Group-6'),
        ('energetic', 'mood/Group-7'),
        ('tired', 'mood/Group-1'),
        ('apathetic', 'mood/Group-2'),
        ('irritated', 'mood/Group-5'),
        ('sad', 'mood/Group-3'),
        ('depressed', 'mood/Group-4'),
      ]),
      _section('Body', BodySymptom.values, (value) => setState(() {
          _symptoms.contains(value) ? _symptoms.remove(value) : _symptoms.add(value);
        }),_symptoms, const [
        ('headache', 'body/Group (2)'),
        ('dizziness', 'body/Group 210'),
        ('pimples', 'body/Group 209'),
        ('muscle pain', 'body/Layer_1'),
        ('itching', 'body/Group 208'),
      ]),
      Center(child: PinkButton('Save Logs', onPressed:()=> onSave(context))),
    ],
  );

  /// [items] must be in the same order as the enum [values].
  Widget _section(
    String title,
    List values,
    ValueChanged? onTap,
    Set selected,
    
    List<(String, String)> items,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: ts(14)),
      const SizedBox(height: 10),
      LayoutBuilder(
        builder: (context, box) => Wrap(
          runSpacing: 10,
          children: [
            for (var i = 0; i < values.length; i++)
              SizedBox(
                width: (box.maxWidth / 5).floorToDouble(),
                child: AssetIcon(
                  label: items[i].$1,
                  asset:  '$_dir/${items[i].$2}.svg' ,
                  selected: selected.contains(values[i]),
                  onTap: () => {onTap?.call(values[i]), print(selected)},
                ),
              ),
          ],
        ),
      ),
      const SizedBox(height: 20),
    ],
  );
}
