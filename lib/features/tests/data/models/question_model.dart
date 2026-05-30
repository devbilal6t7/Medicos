class QuestionModel {
  const QuestionModel({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswer,
  });

  final int id;
  final String question;
  final Map<String, String> options;
  final String correctAnswer;

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    final rawOptions = Map<String, dynamic>.from(json['options'] as Map);

    return QuestionModel(
      id: json['id'] as int,
      question: json['question'] as String,
      options: rawOptions.map(
        (key, value) => MapEntry(key, value.toString()),
      ),
      correctAnswer: json['correctAnswer'] as String,
    );
  }
}

class TestModel {
  const TestModel({
    required this.subject,
    required this.durationMinutes,
    required this.totalQuestions,
    required this.questions,
  });

  final String subject;
  final int durationMinutes;
  final int totalQuestions;
  final List<QuestionModel> questions;

  factory TestModel.fromJson(Map<String, dynamic> json) {
    final questionsJson = json['questions'] as List<dynamic>;

    return TestModel(
      subject: json['subject'] as String,
      durationMinutes: json['durationMinutes'] as int,
      totalQuestions: json['totalQuestions'] as int,
      questions: questionsJson
          .map(
            (question) => QuestionModel.fromJson(
              Map<String, dynamic>.from(question as Map),
            ),
          )
          .toList(growable: false),
    );
  }
}
