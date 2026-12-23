

enum FlowLevel {
  spotting('Spotting', 'bloodFlow/Spotting'),
  little('Little', 'bloodFlow/Little'),
  medium('Medium', 'bloodFlow/Medium'),
  large('Large', 'bloodFlow/Large'),
  heavy('Heavy', 'bloodFlow/Heavy'); // Semicolon required after the last value

  final String label;
  final String assetPath;

  const FlowLevel(this.label, this.assetPath);
}

enum BloodColor { 
       lightRed('light Red', 'bloodColor/LightRed'),
       brightRed ('bright Red', 'bloodColor/BrightRed'),
        darkRed('dark Red', 'bloodColor/DarkRed'),
        brown('brown', 'bloodColor/Brown'),
       black ('black', 'bloodColor/B');

  final String label;
  final String assetPath;

  const BloodColor(this.label, this.assetPath);}

enum CrampLevel { 
         none('none', 'menstrualCramps/Group'),
       rarely ('rarely', 'menstrualCramps/Group-1'),
       slightly ('slightly', 'menstrualCramps/Group-4'),
       very ('very', 'menstrualCramps/Group-2'),
        extremely('extremely', 'menstrualCramps/Group-3');
  
  final String label;
  final String assetPath;

  const CrampLevel(this.label , this.assetPath);

  }

   
  
    

enum Mood {

     calm ('calm', 'mood/Group'),
       happy ('happy', 'mood/Group-6'),
       energetic ('energetic', 'mood/Group-7'),
       tired ('tired', 'mood/Group-1'),
       apathetic ('apathetic', 'mood/Group-2'),
       irritated ('irritated', 'mood/Group-5'),
       sad ('sad', 'mood/Group-3'),
       depressed ('depressed', 'mood/Group-4');
 final String label;
  final String assetPath;

  const Mood(this.label , this.assetPath);

  }


enum BodySymptom { 
  
       headache('headache', 'body/Group (2)'),
       dizziness ('dizziness', 'body/Group 210'),
       pimples ('pimples', 'body/Group 209'),
       musclePain ('muscle pain', 'body/Layer_1'),
      itching ('itching', 'body/Group 208');
  
 final String label;
  final String assetPath;

  const BodySymptom(this.label , this.assetPath);

  }


class DailyLog {
  // no need id cus every daily log is already store inside a cycle so no need an id to link back to its cycle
  // The date is its identifier
  final DateTime date;

  final FlowLevel? flow;
  final BloodColor? bloodColor;
  final CrampLevel? cramps;
  final Set<Mood>? moods;
  final Set<BodySymptom>? bodySymptoms;

  bool get isEmpty =>
      flow == null &&
      bloodColor == null &&
      cramps == null &&
      (moods?.isEmpty ?? true) &&
      (bodySymptoms?.isEmpty ?? true);


  DailyLog({
    required DateTime date,
    this.flow,
    this.bloodColor,
    this.cramps,
    this.moods = const {},
    this.bodySymptoms = const {},
  }) : date = DateTime(date.year, date.month, date.day);





  @override
  String toString() =>
      'DailyLog date: $date, flow: $flow, cramps: $cramps, moods: $moods, '
      'body: $bodySymptoms';
}
