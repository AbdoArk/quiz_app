

class QuestionModel {
  final String questionNumber;
  final String titel;
  final List<String> choices;
  final List<String> correctAnswers;
  final bool isSingleChoice;

  QuestionModel({
    required this.questionNumber, 
    required this.titel, 
    required this.choices, 
    required this.correctAnswers, required this.isSingleChoice
    });

    @override
  bool operator ==(Object other) {
   if(identical(this, other)) return true;
    return other is QuestionModel && 
    other.questionNumber == questionNumber &&
    other.titel == titel &&
    other.choices ==choices &&
    correctAnswers == correctAnswers &&
    other.isSingleChoice == isSingleChoice ;
  }
  @override
  int get hashCode => 
  questionNumber.hashCode ^
  titel.hashCode ^
  choices.hashCode ^
  correctAnswers.hashCode ^
  isSingleChoice.hashCode ;
}

List<QuestionModel>questions(){
  return [
    QuestionModel(
      questionNumber: '1', 
     titel:'How would you describe \nyour level of satisfaction \nwith the healthcare \nsystem?' , 
     choices: ['Very satisfied', 'Somewhat satisfied', 'Satisfied' , 'Not satisfied'], 
     correctAnswers: ['Very satisfied'], 
     isSingleChoice: true
    ),
     QuestionModel(
     questionNumber: '2', 
     titel: 'What do you say if \nI told you a bad news', 
     choices: ['oh', 'I not know', 'get out', 'thanks'], 
     correctAnswers: ['get out',], 
     isSingleChoice: true
    ),
    QuestionModel(
     questionNumber: '2', 
     titel: 'What do you do in \nFree your time', 
     choices: ['Nothing', 'Play Games', 'Read', 'Study'], 
     correctAnswers: ['Play Games', 'Read',], 
     isSingleChoice: false
    ),
  ];

}