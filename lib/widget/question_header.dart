import 'package:flutter/material.dart';
import 'package:quiz_app/models/question_model.dart';

class QuestionHeader extends StatelessWidget {
  final QuestionModel question;
  
  const QuestionHeader({
    super.key, 
    required this.question
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: ShapeDecoration(
        color: const Color(0xFF9383FF),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 1,
            color: const Color(0xFFB8B2FF) /* OUTLINE-VIOLET */,
          ),
            borderRadius: BorderRadius.circular(100),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 8,
        children: [
          Text(
            'Question ${question.questionNumber}',
            style: TextStyle(
              color: Colors.white /* MAINE-WHITE */,
              fontSize: 12,
              fontFamily: 'Gilroy',
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}