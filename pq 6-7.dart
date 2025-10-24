import 'dart:io';

class Question {
  String questionText;
  List<String> options;
  int correctOption;

  Question(this.questionText, this.options, this.correctOption);
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void start() {
    print('=== Quiz Started ===\n');
    for (var q in questions) {
      print(q.questionText);
      for (int i = 0; i < q.options.length; i++) {
        print('${i + 1}. ${q.options[i]}');
      }

      stdout.write('Your answer (1–${q.options.length}): ');
      int? ans = int.tryParse(stdin.readLineSync()!);

      if (ans != null && ans - 1 == q.correctOption) {
        print('Correct!\n');
        score++;
      } else {
        print('Wrong! Correct answer: ${q.options[q.correctOption]}\n');
      }
    }

    print('=== Quiz Ended ===');
    print('Your Score: $score / ${questions.length}');
  }
}

void main() {
  List<Question> questionList = [
    Question('What is the capital of Bangladesh?', [
      'Dhaka',
      'Chittagong',
      'Sylhet',
      'Khulna',
    ], 0),
    Question('Which language is used for Flutter?', [
      'Python',
      'Dart',
      'C++',
      'Java',
    ], 1),
    Question('Who developed Dart?', ['Apple', 'Microsoft', 'Google', 'IBM'], 2),
  ];

  Quiz quiz = Quiz(questionList);
  quiz.start();
}
