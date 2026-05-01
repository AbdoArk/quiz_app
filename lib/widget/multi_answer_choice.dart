import 'package:flutter/material.dart';
import 'package:quiz_app/models/question_manger.dart';
import 'package:quiz_app/widget/multi_choice_item.dart';

class MultiAnswerChoicesListView extends StatelessWidget{
  final int questionIndex;
  final QuestionManger questionManger;

  const MultiAnswerChoicesListView({super.key, 
  required this.questionIndex, 
  required this.questionManger
  });

  @override
  Widget build(BuildContext context) {
   return ListView.builder(
    itemCount: questionManger.questions[questionIndex].choices.length,
    itemBuilder: (context ,index){
    return MultiChoiceItem(choice: questionManger.questions[questionIndex].choices[index], 
    questionManger: questionManger, 
    questoinIndex: questionIndex,);
   });
  }
}
