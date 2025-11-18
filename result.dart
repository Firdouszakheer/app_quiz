import 'package:flutter/material.dart';

class Result extends StatelessWidget {
  final int resultScore;
  final VoidCallback resetHandler;

  const Result(this.resultScore, this.resetHandler, {super.key});

  String get resultPhrase {
    String resultText = "You did it!";
    if (resultScore <= 5) {
      resultText = "You're amazing";
    } else if (resultScore <= 12) {
      resultText = "You're likable";
    } else if (resultScore <= 16) {
      resultText = "You are strange";
    } else {
      resultText = "Your choice is so bad";
    }
    return resultText;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            resultPhrase,
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          Text(
            'Your score: $resultScore',
            style: TextStyle(fontSize: 24),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20), // Add some space between text and button
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightBlue, // Background color
            ),
            onPressed: resetHandler,
            child: Text(
              'Restart Quiz',
              style: TextStyle(color: Colors.black), // Text color
            ),
          ),
        ],
      ),
    );
  }
}
