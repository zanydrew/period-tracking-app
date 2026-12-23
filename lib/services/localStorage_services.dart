import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';



class LocalstorageServices  {



Future <void> isSetUp(bool status) async{
  final  prefs = await SharedPreferences.getInstance();
  
  await prefs.setBool('isSetUp', status);
  
}

Future <bool> getStatus() async{
  final  prefs = await SharedPreferences.getInstance();
  bool? status = prefs.getBool('isSetUp');
return status! ; 
}
 

 
}