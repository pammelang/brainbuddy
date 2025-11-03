import '../models/lesson.dart';

List<Lesson> getMathLessons() {
  return [
    // Level 1: Counting 1-5
    Lesson(
      id: 'math_1',
      title: 'Counting 1-5',
      description: 'Let\'s learn to count to 5!',
      subject: SubjectType.math,
      level: 1,
      starReward: 3,
      questions: [
        Question(
          id: 'math_1_q1',
          question: 'How many circles? ⭕',
          type: QuestionType.counting,
          options: ['1', '2', '3', '4'],
          correctAnswer: '1',
        ),
        Question(
          id: 'math_1_q2',
          question: 'How many stars? ⭐⭐',
          type: QuestionType.counting,
          options: ['1', '2', '3', '4'],
          correctAnswer: '2',
        ),
        Question(
          id: 'math_1_q3',
          question: 'How many hearts? ❤️❤️❤️',
          type: QuestionType.counting,
          options: ['2', '3', '4', '5'],
          correctAnswer: '3',
        ),
        Question(
          id: 'math_1_q4',
          question: 'How many flowers? 🌸🌸🌸🌸',
          type: QuestionType.counting,
          options: ['2', '3', '4', '5'],
          correctAnswer: '4',
        ),
        Question(
          id: 'math_1_q5',
          question: 'How many apples? 🍎🍎🍎🍎🍎',
          type: QuestionType.counting,
          options: ['3', '4', '5', '6'],
          correctAnswer: '5',
        ),
      ],
    ),

    // Level 2: Counting 6-10
    Lesson(
      id: 'math_2',
      title: 'Counting 6-10',
      description: 'Let\'s count higher numbers!',
      subject: SubjectType.math,
      level: 2,
      starReward: 3,
      questions: [
        Question(
          id: 'math_2_q1',
          question: 'How many bananas? 🍌🍌🍌🍌🍌🍌',
          type: QuestionType.counting,
          options: ['5', '6', '7', '8'],
          correctAnswer: '6',
        ),
        Question(
          id: 'math_2_q2',
          question: 'How many balls? ⚽⚽⚽⚽⚽⚽⚽',
          type: QuestionType.counting,
          options: ['6', '7', '8', '9'],
          correctAnswer: '7',
        ),
        Question(
          id: 'math_2_q3',
          question: 'How many cars? 🚗🚗🚗🚗🚗🚗🚗🚗',
          type: QuestionType.counting,
          options: ['6', '7', '8', '9'],
          correctAnswer: '8',
        ),
        Question(
          id: 'math_2_q4',
          question: 'How many trees? 🌲🌲🌲🌲🌲🌲🌲🌲🌲',
          type: QuestionType.counting,
          options: ['7', '8', '9', '10'],
          correctAnswer: '9',
        ),
        Question(
          id: 'math_2_q5',
          question: 'How many candies? 🍬🍬🍬🍬🍬🍬🍬🍬🍬🍬',
          type: QuestionType.counting,
          options: ['8', '9', '10', '11'],
          correctAnswer: '10',
        ),
      ],
    ),

    // Level 3: Simple Addition (1-5)
    Lesson(
      id: 'math_3',
      title: 'Adding Numbers',
      description: 'Learn to add small numbers!',
      subject: SubjectType.math,
      level: 3,
      starReward: 4,
      questions: [
        Question(
          id: 'math_3_q1',
          question: '1 + 1 = ?',
          type: QuestionType.multipleChoice,
          options: ['1', '2', '3', '4'],
          correctAnswer: '2',
          hint: 'Count: 🍎 + 🍎',
        ),
        Question(
          id: 'math_3_q2',
          question: '2 + 1 = ?',
          type: QuestionType.multipleChoice,
          options: ['2', '3', '4', '5'],
          correctAnswer: '3',
          hint: 'Count: 🍎🍎 + 🍎',
        ),
        Question(
          id: 'math_3_q3',
          question: '2 + 2 = ?',
          type: QuestionType.multipleChoice,
          options: ['2', '3', '4', '5'],
          correctAnswer: '4',
          hint: 'Count: 🍎🍎 + 🍎🍎',
        ),
        Question(
          id: 'math_3_q4',
          question: '3 + 1 = ?',
          type: QuestionType.multipleChoice,
          options: ['3', '4', '5', '6'],
          correctAnswer: '4',
        ),
        Question(
          id: 'math_3_q5',
          question: '3 + 2 = ?',
          type: QuestionType.multipleChoice,
          options: ['4', '5', '6', '7'],
          correctAnswer: '5',
        ),
      ],
    ),

    // Level 4: Simple Subtraction (1-5)
    Lesson(
      id: 'math_4',
      title: 'Taking Away',
      description: 'Learn to subtract numbers!',
      subject: SubjectType.math,
      level: 4,
      starReward: 4,
      questions: [
        Question(
          id: 'math_4_q1',
          question: '2 - 1 = ?',
          type: QuestionType.multipleChoice,
          options: ['0', '1', '2', '3'],
          correctAnswer: '1',
          hint: 'Start with 2, take away 1',
        ),
        Question(
          id: 'math_4_q2',
          question: '3 - 1 = ?',
          type: QuestionType.multipleChoice,
          options: ['1', '2', '3', '4'],
          correctAnswer: '2',
        ),
        Question(
          id: 'math_4_q3',
          question: '4 - 2 = ?',
          type: QuestionType.multipleChoice,
          options: ['1', '2', '3', '4'],
          correctAnswer: '2',
        ),
        Question(
          id: 'math_4_q4',
          question: '5 - 1 = ?',
          type: QuestionType.multipleChoice,
          options: ['3', '4', '5', '6'],
          correctAnswer: '4',
        ),
        Question(
          id: 'math_4_q5',
          question: '5 - 3 = ?',
          type: QuestionType.multipleChoice,
          options: ['1', '2', '3', '4'],
          correctAnswer: '2',
        ),
      ],
    ),

    // Level 5: Shapes
    Lesson(
      id: 'math_5',
      title: 'Learning Shapes',
      description: 'Identify different shapes!',
      subject: SubjectType.math,
      level: 5,
      starReward: 4,
      questions: [
        Question(
          id: 'math_5_q1',
          question: 'What shape has 3 sides? 🔺',
          type: QuestionType.multipleChoice,
          options: ['CIRCLE', 'SQUARE', 'TRIANGLE', 'RECTANGLE'],
          correctAnswer: 'TRIANGLE',
        ),
        Question(
          id: 'math_5_q2',
          question: 'What shape has no corners? ⭕',
          type: QuestionType.multipleChoice,
          options: ['CIRCLE', 'SQUARE', 'TRIANGLE', 'RECTANGLE'],
          correctAnswer: 'CIRCLE',
        ),
        Question(
          id: 'math_5_q3',
          question: 'What shape has 4 equal sides? ⬛',
          type: QuestionType.multipleChoice,
          options: ['CIRCLE', 'SQUARE', 'TRIANGLE', 'RECTANGLE'],
          correctAnswer: 'SQUARE',
        ),
        Question(
          id: 'math_5_q4',
          question: 'How many corners does a square have?',
          type: QuestionType.multipleChoice,
          options: ['2', '3', '4', '5'],
          correctAnswer: '4',
        ),
        Question(
          id: 'math_5_q5',
          question: 'How many sides does a circle have?',
          type: QuestionType.multipleChoice,
          options: ['0', '1', '2', '3'],
          correctAnswer: '0',
        ),
      ],
    ),

    // Level 6: Bigger and Smaller
    Lesson(
      id: 'math_6',
      title: 'Comparing Numbers',
      description: 'Which number is bigger?',
      subject: SubjectType.math,
      level: 6,
      starReward: 4,
      questions: [
        Question(
          id: 'math_6_q1',
          question: 'Which number is bigger: 3 or 5?',
          type: QuestionType.multipleChoice,
          options: ['3', '5'],
          correctAnswer: '5',
        ),
        Question(
          id: 'math_6_q2',
          question: 'Which number is smaller: 7 or 4?',
          type: QuestionType.multipleChoice,
          options: ['7', '4'],
          correctAnswer: '4',
        ),
        Question(
          id: 'math_6_q3',
          question: 'Which number is bigger: 8 or 6?',
          type: QuestionType.multipleChoice,
          options: ['8', '6'],
          correctAnswer: '8',
        ),
        Question(
          id: 'math_6_q4',
          question: 'Which number comes after 9?',
          type: QuestionType.multipleChoice,
          options: ['8', '9', '10', '11'],
          correctAnswer: '10',
        ),
        Question(
          id: 'math_6_q5',
          question: 'Which number comes before 5?',
          type: QuestionType.multipleChoice,
          options: ['3', '4', '5', '6'],
          correctAnswer: '4',
        ),
      ],
    ),

    // Level 7: Addition (6-10)
    Lesson(
      id: 'math_7',
      title: 'Adding Bigger Numbers',
      description: 'Practice adding larger numbers!',
      subject: SubjectType.math,
      level: 7,
      starReward: 5,
      questions: [
        Question(
          id: 'math_7_q1',
          question: '5 + 2 = ?',
          type: QuestionType.multipleChoice,
          options: ['6', '7', '8', '9'],
          correctAnswer: '7',
        ),
        Question(
          id: 'math_7_q2',
          question: '4 + 3 = ?',
          type: QuestionType.multipleChoice,
          options: ['6', '7', '8', '9'],
          correctAnswer: '7',
        ),
        Question(
          id: 'math_7_q3',
          question: '5 + 4 = ?',
          type: QuestionType.multipleChoice,
          options: ['7', '8', '9', '10'],
          correctAnswer: '9',
        ),
        Question(
          id: 'math_7_q4',
          question: '6 + 3 = ?',
          type: QuestionType.multipleChoice,
          options: ['8', '9', '10', '11'],
          correctAnswer: '9',
        ),
        Question(
          id: 'math_7_q5',
          question: '5 + 5 = ?',
          type: QuestionType.multipleChoice,
          options: ['8', '9', '10', '11'],
          correctAnswer: '10',
        ),
      ],
    ),

    // Level 8: Patterns
    Lesson(
      id: 'math_8',
      title: 'Number Patterns',
      description: 'Find the missing number!',
      subject: SubjectType.math,
      level: 8,
      starReward: 5,
      questions: [
        Question(
          id: 'math_8_q1',
          question: 'What comes next? 1, 2, 3, __',
          type: QuestionType.multipleChoice,
          options: ['2', '3', '4', '5'],
          correctAnswer: '4',
        ),
        Question(
          id: 'math_8_q2',
          question: 'What comes next? 2, 4, 6, __',
          type: QuestionType.multipleChoice,
          options: ['7', '8', '9', '10'],
          correctAnswer: '8',
        ),
        Question(
          id: 'math_8_q3',
          question: 'What is missing? 5, __, 7, 8',
          type: QuestionType.multipleChoice,
          options: ['4', '5', '6', '7'],
          correctAnswer: '6',
        ),
        Question(
          id: 'math_8_q4',
          question: 'What comes next? 1, 3, 5, __',
          type: QuestionType.multipleChoice,
          options: ['6', '7', '8', '9'],
          correctAnswer: '7',
        ),
        Question(
          id: 'math_8_q5',
          question: 'What is missing? 10, 9, __, 7',
          type: QuestionType.multipleChoice,
          options: ['6', '7', '8', '9'],
          correctAnswer: '8',
        ),
      ],
    ),

    // Level 9: More Subtraction
    Lesson(
      id: 'math_9',
      title: 'Subtracting Bigger Numbers',
      description: 'Practice subtraction with larger numbers!',
      subject: SubjectType.math,
      level: 9,
      starReward: 5,
      questions: [
        Question(
          id: 'math_9_q1',
          question: '7 - 2 = ?',
          type: QuestionType.multipleChoice,
          options: ['4', '5', '6', '7'],
          correctAnswer: '5',
        ),
        Question(
          id: 'math_9_q2',
          question: '8 - 3 = ?',
          type: QuestionType.multipleChoice,
          options: ['4', '5', '6', '7'],
          correctAnswer: '5',
        ),
        Question(
          id: 'math_9_q3',
          question: '9 - 4 = ?',
          type: QuestionType.multipleChoice,
          options: ['4', '5', '6', '7'],
          correctAnswer: '5',
        ),
        Question(
          id: 'math_9_q4',
          question: '10 - 3 = ?',
          type: QuestionType.multipleChoice,
          options: ['5', '6', '7', '8'],
          correctAnswer: '7',
        ),
        Question(
          id: 'math_9_q5',
          question: '10 - 5 = ?',
          type: QuestionType.multipleChoice,
          options: ['3', '4', '5', '6'],
          correctAnswer: '5',
        ),
      ],
    ),

    // Level 10: Mixed Problems
    Lesson(
      id: 'math_10',
      title: 'Math Challenge',
      description: 'Test all your math skills!',
      subject: SubjectType.math,
      level: 10,
      starReward: 6,
      questions: [
        Question(
          id: 'math_10_q1',
          question: 'If you have 3 apples and get 4 more, how many do you have?',
          type: QuestionType.multipleChoice,
          options: ['5', '6', '7', '8'],
          correctAnswer: '7',
        ),
        Question(
          id: 'math_10_q2',
          question: 'If you have 10 candies and eat 4, how many are left?',
          type: QuestionType.multipleChoice,
          options: ['4', '5', '6', '7'],
          correctAnswer: '6',
        ),
        Question(
          id: 'math_10_q3',
          question: '6 + 4 = ?',
          type: QuestionType.multipleChoice,
          options: ['8', '9', '10', '11'],
          correctAnswer: '10',
        ),
        Question(
          id: 'math_10_q4',
          question: 'How many sides does a triangle have?',
          type: QuestionType.multipleChoice,
          options: ['2', '3', '4', '5'],
          correctAnswer: '3',
        ),
        Question(
          id: 'math_10_q5',
          question: 'What number is bigger: 9 or 7?',
          type: QuestionType.multipleChoice,
          options: ['7', '8', '9', '10'],
          correctAnswer: '9',
        ),
      ],
    ),
  ];
}

