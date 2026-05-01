

import 'package:quiz_app/models/question_model.dart';
import 'package:quiz_app/models/questoin_answer.dart';

class QuestionManger {
  final List<QuestionModel> questions;
  List<QuestoinAnswer> questionsAnswers =[];

  QuestionManger({required this.questions});



  static bool listsMatch(List<String>user , List<String>correct){
    if (user.length !=correct.length)return false;
    final a=List<String>.from(user)..sort();
    final b=List<String>.from(correct)..sort();
    for(int i=0 ; i<a.length ; i++){
      if(a[i] !=b[i])return false;
    }
    return true;
  }

  int calculateResult(){
    int correctAnswers =0;
    for(int i=0 ; i< questionsAnswers.length ;i++){
      if(listsMatch(questionsAnswers[i].answers, questionsAnswers[i].question.correctAnswers)){
         correctAnswers+=10;
      }
    }
    return correctAnswers;
  }

  QuestoinAnswer? getQuestionAnswer(QuestionModel question){
    QuestoinAnswer? questoinAnswer;
    for(var answer in questionsAnswers){
      if(answer.question == question){
        questoinAnswer =answer;
        break;
      }
    }
    return questoinAnswer;
  }


  void addQuestionAnswerForSingleAnwer(int questionIndex,String answer){
    final questionsAnswer =  QuestoinAnswer(
      question: questions[questionIndex], 
      answers: [answer]);
      
    if(questionsAnswers.contains(questionsAnswer)){
      var questionAnswerIndex = questionsAnswers.indexOf(questionsAnswer);
      questionsAnswers.remove(questionsAnswer);
      questionsAnswers.insert(questionAnswerIndex, questionsAnswer);
    }else{
      questionsAnswers.add(QuestoinAnswer(
      question: questions[questionIndex], 
      answers: [answer]
    ));
    }
  
  }

  void addQuestionAnswerForMultiAnwer(int questionIndex, String answer){
    var question =questions[questionIndex];
    var questoinAnswer =getQuestionAnswer(question);
    if(questoinAnswer==null){
      questionsAnswers.add(QuestoinAnswer(question: question, answers: [answer]));
    }else{
      questoinAnswer.answers.add(answer);
    }
  }


  void removeQuestionAnwerChoice(int questoinIndex , String choice){
    final question =questions[questoinIndex];
    var questionAnswer = getQuestionAnswer(question);
    if(questionAnswer == null) return;
    questionAnswer.answers.remove(choice);
    
  }

}