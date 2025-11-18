import 'package:flutter/material.dart';

class Answer extends StatelessWidget {
  final VoidCallback selectHandler;
  final String answerText;
   const Answer(this.selectHandler,this.answerText, {super.key});
  @override
  Widget build(BuildContext context) {
   
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(15),
      child: ElevatedButton(
        onPressed: selectHandler,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue, // Button background color
          foregroundColor: Colors.black, // Text color
          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        ),
        child: Text(answerText),
      
      ),
    );
  }
}
