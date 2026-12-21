import 'package:flutter/material.dart';

class QuestionsContainer extends StatelessWidget {
  final String text;

  const QuestionsContainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 217,
      height: 63,
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Color(0xffF9F080),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color(0xff965C2C)),
      ),
      child: Container(
        width: 200,
        height: 51,
        decoration: BoxDecoration(
          color: Color(0xffFEF2DA),
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(text, textAlign: TextAlign.center),
      ),
    );
  }
}
