import 'package:flutter/material.dart';
import 'package:quiz_app/models/question_manger.dart';
import 'package:quiz_app/widget/not_selected_choice.dart';

class MultiChoiceItem extends StatefulWidget {
  final String choice;
  final QuestionManger questionManger;
  final int questoinIndex;

  const MultiChoiceItem({super.key, 
    required this.choice, 
    required this.questionManger, 
    required this.questoinIndex
  });

  @override
  State<MultiChoiceItem> createState() => _MultiChoiceItemState();
}

class _MultiChoiceItemState extends State<MultiChoiceItem> with AutomaticKeepAliveClientMixin {
  bool isSelected=false;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return GestureDetector(
      onTap: () {
        setState(() {
          isSelected =!isSelected;
        });
          if (isSelected) {
            widget.questionManger.addQuestionAnswerForMultiAnwer(
              widget.questoinIndex,
              widget.choice
            );
          }else{
            widget.questionManger.removeQuestionAnwerChoice(
              widget.questoinIndex,
              widget.choice);
          }
      },
      child: isSelected
      ?SelectedMultiChoicesItem(choice:widget.choice)
      : NotSelectedChoicesItem(choice: widget.choice)
    );
  }
  
  @override
  bool get wantKeepAlive => true;
}

class SelectedMultiChoicesItem extends StatelessWidget{
  final String choice;
  
  const SelectedMultiChoicesItem({super.key, required this.choice, });

  @override
  Widget build(BuildContext context) {
   return Padding(
     padding: const EdgeInsets.only(top: 4, bottom: 4),
     child: Container(
       width: double.infinity,
       padding: const EdgeInsets.all(15),
       decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment(0.00 , 1.00),
          end:Alignment(1.00 , 0.17) ,
          colors: [const Color(0xffb8b2ff), const Color(0xffc6c2f7)]
          ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12)
        ),),
       child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 16,
        children: [
          CircleAvatar(
            radius: 12,
           backgroundColor: Color(0xff2B0063),
           child: Padding(
            padding: const EdgeInsets.all(1.0),
            child:CircleAvatar( 
              backgroundColor:  Color(0xff2B0063),
            ),)),
          Text(
            choice,
            style: TextStyle(
             color: const Color(0xFF2B0062) /* MAINE-VIOLET */,
             fontSize: 16,
             fontFamily: 'Gilroy',
             fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
     ),
   );
  }
}





