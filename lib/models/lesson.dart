enum SubjectType {
  english,
  math,
}

enum QuestionType {
  multipleChoice,
  matching,
  fillInBlank,
  tracing,
  counting,
}

class Lesson {
  final String id;
  final String title;
  final String description;
  final SubjectType subject;
  final int level; // 1-10
  final List<Question> questions;
  final int requiredScore; // Minimum score to pass (out of 100)
  final int starReward; // Stars earned on completion
  final String? imageAsset;

  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.subject,
    required this.level,
    required this.questions,
    this.requiredScore = 70,
    this.starReward = 3,
    this.imageAsset,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'subject': subject.name,
        'level': level,
        'questions': questions.map((q) => q.toJson()).toList(),
        'requiredScore': requiredScore,
        'starReward': starReward,
        'imageAsset': imageAsset,
      };

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        subject: SubjectType.values.firstWhere((e) => e.name == json['subject']),
        level: json['level'],
        questions: (json['questions'] as List)
            .map((q) => Question.fromJson(q))
            .toList(),
        requiredScore: json['requiredScore'] ?? 70,
        starReward: json['starReward'] ?? 3,
        imageAsset: json['imageAsset'],
      );
}

class Question {
  final String id;
  final String question;
  final QuestionType type;
  final List<String> options;
  final String correctAnswer;
  final String? hint;
  final String? imageAsset;
  final int points;

  Question({
    required this.id,
    required this.question,
    required this.type,
    required this.options,
    required this.correctAnswer,
    this.hint,
    this.imageAsset,
    this.points = 10,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'question': question,
        'type': type.name,
        'options': options,
        'correctAnswer': correctAnswer,
        'hint': hint,
        'imageAsset': imageAsset,
        'points': points,
      };

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        id: json['id'],
        question: json['question'],
        type: QuestionType.values.firstWhere((e) => e.name == json['type']),
        options: List<String>.from(json['options']),
        correctAnswer: json['correctAnswer'],
        hint: json['hint'],
        imageAsset: json['imageAsset'],
        points: json['points'] ?? 10,
      );
}

