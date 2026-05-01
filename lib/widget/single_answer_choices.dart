import 'package:flutter/material.dart';
import 'package:quiz_app/models/question_manger.dart';
import 'package:quiz_app/widget/choices_item.dart';
import 'package:quiz_app/widget/not_selected_choice.dart';

class SingleAnswerChoicesListView extends StatefulWidget{
  final int questionIndex;
  final QuestionManger questionManger;

  const SingleAnswerChoicesListView({super.key, 
  required this.questionManger, 
  required this.questionIndex
  });

  @override
  State<SingleAnswerChoicesListView> createState() => _SingleAnswerChoicesListViewState();
}

class _SingleAnswerChoicesListViewState
 extends State<SingleAnswerChoicesListView> with AutomaticKeepAliveClientMixin {
  
  int selectedChoiceIndex= -1;
  @override
  Widget build(BuildContext context) {
    super.build(context);
   return ListView.builder(
    itemCount: widget.questionManger.questions[widget.questionIndex].choices.length,
    itemBuilder: (context ,index){
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedChoiceIndex=index;
        });
        widget.questionManger.addQuestionAnswerForSingleAnwer(widget.questionIndex, 
          widget
          .questionManger
          .questions[widget.questionIndex]
          .choices[selectedChoiceIndex]
        );
      },
      child: selectedChoiceIndex==index?
       SelectedSingleChoicesItem(
        choices:widget.questionManger.questions[widget.questionIndex].choices[index], )
        : NotSelectedChoicesItem(
          choice: widget.questionManger.questions[widget.questionIndex].choices[index], )
    );
   });
  }
  
  @override
  bool get wantKeepAlive => true;
}


