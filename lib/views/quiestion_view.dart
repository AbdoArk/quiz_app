import 'package:flutter/material.dart';
import 'package:quiz_app/models/question_manger.dart';
import 'package:quiz_app/models/question_model.dart';
import 'package:quiz_app/widget/action_buttons.dart';
import 'package:quiz_app/widget/custom_background_container.dart';
import 'package:quiz_app/widget/question_item.dart';

class QuiestionView extends StatefulWidget{
  const QuiestionView({super.key,});

  @override
  State<QuiestionView> createState() => _QuiestionViewState();
}

class _QuiestionViewState extends State<QuiestionView> {
  late QuestionManger questionManger ;
  late final PageController pageController;
  @override
  void initState(){
    super.initState();
    questionManger=QuestionManger(questions: questions());
    pageController=PageController();
  }

  @override
  void dispose(){
    super.dispose();
    pageController=PageController();
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    body: CustomBackgroundContainer(
      image: 'assets/images/GRADIENT_quiz.png',
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: questions().length,
                itemBuilder: (context, index){
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: QuestionItem(
                      questionIndex: index, 
                      questionManger: questionManger,
                    ),
                  );
                })
            ),
            ActionButtons(
              onNext: () { 
                print(questionManger.calculateResult());
               pageController.nextPage(
                duration: Duration(milliseconds: 300),
                curve:  Curves.easeInOut
                );
              }, 
              onBack: () { 
               pageController.previousPage(
                duration: Duration(milliseconds: 300),
                curve:  Curves.easeInOut);
              },
            ),
            SizedBox(height: 55,),
          ],
        ),
      )),
    );
  }
}

