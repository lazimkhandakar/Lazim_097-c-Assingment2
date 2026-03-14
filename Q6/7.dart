import 'dart:io';
class Question {
  String questionText;
  List<String> options;
  int correctAnswer;

  Question(this.questionText, this.options, this.correctAnswer);
  bool checkAnswer(int answer) {
    return answer == correctAnswer;
  }
}
class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void play() {
    for (int i = 0; i < questions.length; i++) {
      print("\nQ${i + 1}: ${questions[i].questionText}");
      for (int j = 0; j < questions[i].options.length; j++) {
        print("${j + 1}. ${questions[i].options[j]}");
      }

      stdout.write("Your answer (1-${questions[i].options.length}): ");
      int? answer = int.parse(stdin.readLineSync()!);

      if (questions[i].checkAnswer(answer)) {
        print("Correct!");
        score++;
      } else {
        print("Wrong! Correct answer: ${questions[i].options[questions[i].correctAnswer - 1]}");
      }
    }

    print("\nQuiz finished! Your score: $score/${questions.length}");
  }
}

void main() {

  List<Question> questions = [
    Question("Fade is player of ?", ["Real", "Barca", "City", "United"], 1),
    Question("2 + 2 = ?", ["3", "4", "5", "6"], 2),
    Question("Which language is this quiz written in?", ["Python", "Java", "Dart", "C++"], 3),
  ];


  Quiz quiz = Quiz(questions);


  quiz.play();
}