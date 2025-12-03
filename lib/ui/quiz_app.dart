import 'package:flutter/material.dart';
import 'package:quiz_app/model/answer.dart';
import '../ui/screens/welcome_screen.dart';
import '../ui/screens/question_screen.dart';
import '../ui/screens/result_screen.dart';
import '../model/quiz.dart';
class QuizApp extends StatefulWidget {
  final Quiz quiz;
  const QuizApp( {super.key, required this.quiz});


  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  int currentIndex = 0;
  int currentQuestionIndex = 0;
  void updateIndex(int newIndex) {
    setState(() {
      currentIndex = newIndex;
    });
  }

  void goToNextQuestion(){
    setState(() {
      if(currentQuestionIndex + 1 < widget.quiz.questions.length){
        currentQuestionIndex++;
      }
      else{
        currentIndex = 2;
      }
    });
  }

  void handleRestartQuiz(){
    setState(() {
      currentIndex = 1;
      currentQuestionIndex = 0;
    });
  }

  void handleSelectedAnswer(String selectedAnswer){
    Answer answer = Answer(answerChoice: selectedAnswer);
    widget.quiz.answers.add(answer);
    print('the answer that the player has selected is: ${answer.answerChoice}');

    goToNextQuestion();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> screens = [
    WelcomeScreen(onChanged: updateIndex,),
    QuestionScreen(
      question: widget.quiz.questions[currentQuestionIndex],
      onAnswerSelected: handleSelectedAnswer,
      onChanged: updateIndex),
    ResultScreen(
      quiz: widget.quiz,
      onChanged: updateIndex,
      onRestart: handleRestartQuiz),
  ];
    return MaterialApp(
      home: Scaffold(
        body: screens[currentIndex]
        // const Center(
        //   child: Column(
        //     mainAxisAlignment: MainAxisAlignment.center,
        //     children: [
        //       Text('TODO !'),
        //     ],
        //   ),
        // ),
      ),
    );
  }
}
