import 'package:flutter/material.dart';

 class WelcomeScreen extends StatelessWidget {
  final ValueChanged<int> onChanged;
  const WelcomeScreen({super.key, required this.onChanged});

  void welcomeScreenIsClicked(){
    onChanged(1);
  }
   
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.blue),
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(image: AssetImage('assets/quiz-logo.png')),
          SizedBox(height: 40),
          ElevatedButton(onPressed: welcomeScreenIsClicked, child: Text('Start Quiz'))
        ],
      
      ) 
      );
  }
}
 
