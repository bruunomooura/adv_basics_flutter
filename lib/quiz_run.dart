import 'package:flutter/material.dart';

class QuizRun extends StatefulWidget {
  const QuizRun({super.key});

  @override
  State<QuizRun> createState() {
    return _QuizRunState();
  }
}

class _QuizRunState extends State<QuizRun> {
  bool _isQuizStarted = false;

  void starQuiz() {
    setState(() {
      _isQuizStarted = true;
    });
  }

  @override
  Widget build(context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double horizontalPadding = screenWidth / 6;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
          ),
          child: Image.asset('assets/images/quiz-logo.png'),
        ),
        Padding(
          padding: const EdgeInsets.only(
            top: 60,
          ),
          child: Text(
            "Learn Flutter the fun way!",
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(
          height: 35,
        ),
        OutlinedButton(
          onPressed: starQuiz,
          style: OutlinedButton.styleFrom(
            // overlayColor: Colors.deepPurple,
            // side: const BorderSide(
            // color: Colors.white,
            // width: 1,
            // ),
            textStyle: const TextStyle(
              fontSize: 20,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text(
            "Start Quiz",
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
