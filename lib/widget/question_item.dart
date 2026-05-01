import 'package:flutter/material.dart';
import 'package:quiz_app/models/question_manger.dart';
import 'package:quiz_app/widget/single_answer_choices.dart';
import 'package:quiz_app/widget/multi_answer_choice.dart';
import 'package:quiz_app/widget/question_header.dart';

class QuestionItem extends StatelessWidget{
  final int  questionIndex;
  final QuestionManger questionManger;
  
  const QuestionItem({super.key,  
  required this.questionManger, 
  required this.questionIndex
  });

  @override
  Widget build(BuildContext context) {
   return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
       QuestionHeader(question: questionManger.questions[questionIndex],),
            SizedBox(height: 16,),
            Text(questionManger.questions[questionIndex].titel,
             style: TextStyle(
               color: Colors.white /* MAINE-WHITE */,
               fontSize: 24,
               fontFamily: 'Gilroy',
               fontWeight: FontWeight.w500,
               ), 
            ),
            SizedBox(height: 16,),
            Expanded(
              child: questionManger.questions[questionIndex].isSingleChoice
              ?SingleAnswerChoicesListView(
                questionIndex: questionIndex, 
                questionManger: questionManger,
              )
              :MultiAnswerChoicesListView(
                questionIndex: questionIndex, 
                questionManger: questionManger,
              )
              ),
    ],

   );
  }
}