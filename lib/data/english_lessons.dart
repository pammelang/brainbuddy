import '../models/lesson.dart';

List<Lesson> getEnglishLessons() {
  return [
    // Level 1: Letter Recognition A-E
    Lesson(
      id: 'eng_1',
      title: 'Learning Letters A-E',
      description: 'Let\'s learn the first 5 letters!',
      subject: SubjectType.english,
      level: 1,
      starReward: 3,
      questions: [
        Question(
          id: 'eng_1_q1',
          question: 'Which letter is this? A',
          type: QuestionType.multipleChoice,
          options: ['A', 'B', 'C', 'D'],
          correctAnswer: 'A',
          hint: 'It looks like a triangle with a line across!',
        ),
        Question(
          id: 'eng_1_q2',
          question: 'Find the letter B',
          type: QuestionType.multipleChoice,
          options: ['A', 'B', 'E', 'D'],
          correctAnswer: 'B',
          hint: 'It has two bumps!',
        ),
        Question(
          id: 'eng_1_q3',
          question: 'Which letter comes after B?',
          type: QuestionType.multipleChoice,
          options: ['A', 'C', 'E', 'D'],
          correctAnswer: 'C',
        ),
        Question(
          id: 'eng_1_q4',
          question: 'Find the letter D',
          type: QuestionType.multipleChoice,
          options: ['B', 'C', 'D', 'E'],
          correctAnswer: 'D',
        ),
        Question(
          id: 'eng_1_q5',
          question: 'Which letter is this? E',
          type: QuestionType.multipleChoice,
          options: ['A', 'B', 'C', 'E'],
          correctAnswer: 'E',
          hint: 'It looks like a comb!',
        ),
      ],
    ),

    // Level 2: Letter Recognition F-J
    Lesson(
      id: 'eng_2',
      title: 'Learning Letters F-J',
      description: 'Let\'s learn more letters!',
      subject: SubjectType.english,
      level: 2,
      starReward: 3,
      questions: [
        Question(
          id: 'eng_2_q1',
          question: 'Which letter is this? F',
          type: QuestionType.multipleChoice,
          options: ['E', 'F', 'G', 'H'],
          correctAnswer: 'F',
        ),
        Question(
          id: 'eng_2_q2',
          question: 'Find the letter G',
          type: QuestionType.multipleChoice,
          options: ['F', 'G', 'H', 'I'],
          correctAnswer: 'G',
        ),
        Question(
          id: 'eng_2_q3',
          question: 'Which letter comes after G?',
          type: QuestionType.multipleChoice,
          options: ['F', 'G', 'H', 'I'],
          correctAnswer: 'H',
        ),
        Question(
          id: 'eng_2_q4',
          question: 'Find the letter I',
          type: QuestionType.multipleChoice,
          options: ['F', 'H', 'I', 'J'],
          correctAnswer: 'I',
        ),
        Question(
          id: 'eng_2_q5',
          question: 'Which letter is this? J',
          type: QuestionType.multipleChoice,
          options: ['G', 'H', 'I', 'J'],
          correctAnswer: 'J',
          hint: 'It looks like a hook!',
        ),
      ],
    ),

    // Level 3: Simple Words - Animals
    Lesson(
      id: 'eng_3',
      title: 'Animal Words',
      description: 'Learn to read simple animal names!',
      subject: SubjectType.english,
      level: 3,
      starReward: 4,
      questions: [
        Question(
          id: 'eng_3_q1',
          question: 'What animal is this? 🐱',
          type: QuestionType.multipleChoice,
          options: ['DOG', 'CAT', 'BIRD', 'FISH'],
          correctAnswer: 'CAT',
        ),
        Question(
          id: 'eng_3_q2',
          question: 'What animal is this? 🐕',
          type: QuestionType.multipleChoice,
          options: ['DOG', 'CAT', 'BIRD', 'FISH'],
          correctAnswer: 'DOG',
        ),
        Question(
          id: 'eng_3_q3',
          question: 'What animal is this? 🐦',
          type: QuestionType.multipleChoice,
          options: ['DOG', 'CAT', 'BIRD', 'FISH'],
          correctAnswer: 'BIRD',
        ),
        Question(
          id: 'eng_3_q4',
          question: 'What animal is this? 🐟',
          type: QuestionType.multipleChoice,
          options: ['DOG', 'CAT', 'BIRD', 'FISH'],
          correctAnswer: 'FISH',
        ),
        Question(
          id: 'eng_3_q5',
          question: 'Which word spells the animal that says "meow"?',
          type: QuestionType.multipleChoice,
          options: ['DOG', 'CAT', 'BIRD', 'COW'],
          correctAnswer: 'CAT',
        ),
      ],
    ),

    // Level 4: Colors
    Lesson(
      id: 'eng_4',
      title: 'Learning Colors',
      description: 'Learn to read color words!',
      subject: SubjectType.english,
      level: 4,
      starReward: 4,
      questions: [
        Question(
          id: 'eng_4_q1',
          question: 'What color is this? 🔴',
          type: QuestionType.multipleChoice,
          options: ['RED', 'BLUE', 'GREEN', 'YELLOW'],
          correctAnswer: 'RED',
        ),
        Question(
          id: 'eng_4_q2',
          question: 'What color is this? 🔵',
          type: QuestionType.multipleChoice,
          options: ['RED', 'BLUE', 'GREEN', 'YELLOW'],
          correctAnswer: 'BLUE',
        ),
        Question(
          id: 'eng_4_q3',
          question: 'What color is this? 🟢',
          type: QuestionType.multipleChoice,
          options: ['RED', 'BLUE', 'GREEN', 'YELLOW'],
          correctAnswer: 'GREEN',
        ),
        Question(
          id: 'eng_4_q4',
          question: 'What color is this? 🟡',
          type: QuestionType.multipleChoice,
          options: ['RED', 'BLUE', 'GREEN', 'YELLOW'],
          correctAnswer: 'YELLOW',
        ),
        Question(
          id: 'eng_4_q5',
          question: 'What color is grass?',
          type: QuestionType.multipleChoice,
          options: ['RED', 'BLUE', 'GREEN', 'YELLOW'],
          correctAnswer: 'GREEN',
        ),
      ],
    ),

    // Level 5: Body Parts
    Lesson(
      id: 'eng_5',
      title: 'Body Parts',
      description: 'Learn words for body parts!',
      subject: SubjectType.english,
      level: 5,
      starReward: 4,
      questions: [
        Question(
          id: 'eng_5_q1',
          question: 'What do you use to see? 👁️',
          type: QuestionType.multipleChoice,
          options: ['EYE', 'EAR', 'NOSE', 'HAND'],
          correctAnswer: 'EYE',
        ),
        Question(
          id: 'eng_5_q2',
          question: 'What do you use to hear? 👂',
          type: QuestionType.multipleChoice,
          options: ['EYE', 'EAR', 'NOSE', 'HAND'],
          correctAnswer: 'EAR',
        ),
        Question(
          id: 'eng_5_q3',
          question: 'What do you use to smell? 👃',
          type: QuestionType.multipleChoice,
          options: ['EYE', 'EAR', 'NOSE', 'HAND'],
          correctAnswer: 'NOSE',
        ),
        Question(
          id: 'eng_5_q4',
          question: 'What do you use to hold things? ✋',
          type: QuestionType.multipleChoice,
          options: ['EYE', 'EAR', 'NOSE', 'HAND'],
          correctAnswer: 'HAND',
        ),
        Question(
          id: 'eng_5_q5',
          question: 'What do you smile with? 😊',
          type: QuestionType.multipleChoice,
          options: ['HAND', 'FOOT', 'MOUTH', 'ARM'],
          correctAnswer: 'MOUTH',
        ),
      ],
    ),

    // Level 6: Family Words
    Lesson(
      id: 'eng_6',
      title: 'Family Words',
      description: 'Learn words about family!',
      subject: SubjectType.english,
      level: 6,
      starReward: 4,
      questions: [
        Question(
          id: 'eng_6_q1',
          question: 'Who is your father\'s wife?',
          type: QuestionType.multipleChoice,
          options: ['MOTHER', 'SISTER', 'AUNT', 'GRANDMOTHER'],
          correctAnswer: 'MOTHER',
        ),
        Question(
          id: 'eng_6_q2',
          question: 'Who is your mother\'s husband?',
          type: QuestionType.multipleChoice,
          options: ['FATHER', 'BROTHER', 'UNCLE', 'GRANDFATHER'],
          correctAnswer: 'FATHER',
        ),
        Question(
          id: 'eng_6_q3',
          question: 'What do you call your parents\' daughter?',
          type: QuestionType.multipleChoice,
          options: ['BROTHER', 'SISTER', 'COUSIN', 'FRIEND'],
          correctAnswer: 'SISTER',
        ),
        Question(
          id: 'eng_6_q4',
          question: 'What do you call your parents\' son?',
          type: QuestionType.multipleChoice,
          options: ['BROTHER', 'SISTER', 'COUSIN', 'FRIEND'],
          correctAnswer: 'BROTHER',
        ),
        Question(
          id: 'eng_6_q5',
          question: 'What do you call your mother\'s mother?',
          type: QuestionType.multipleChoice,
          options: ['AUNT', 'SISTER', 'GRANDMOTHER', 'COUSIN'],
          correctAnswer: 'GRANDMOTHER',
        ),
      ],
    ),

    // Level 7: Action Words
    Lesson(
      id: 'eng_7',
      title: 'Action Words',
      description: 'Learn words for actions!',
      subject: SubjectType.english,
      level: 7,
      starReward: 5,
      questions: [
        Question(
          id: 'eng_7_q1',
          question: 'What are you doing when you move your legs fast? 🏃',
          type: QuestionType.multipleChoice,
          options: ['RUN', 'JUMP', 'SIT', 'SLEEP'],
          correctAnswer: 'RUN',
        ),
        Question(
          id: 'eng_7_q2',
          question: 'What are you doing when you go up and down? 🦘',
          type: QuestionType.multipleChoice,
          options: ['RUN', 'JUMP', 'SIT', 'SLEEP'],
          correctAnswer: 'JUMP',
        ),
        Question(
          id: 'eng_7_q3',
          question: 'What are you doing in a chair? 🪑',
          type: QuestionType.multipleChoice,
          options: ['RUN', 'JUMP', 'SIT', 'SLEEP'],
          correctAnswer: 'SIT',
        ),
        Question(
          id: 'eng_7_q4',
          question: 'What do you do at night? 😴',
          type: QuestionType.multipleChoice,
          options: ['RUN', 'JUMP', 'SIT', 'SLEEP'],
          correctAnswer: 'SLEEP',
        ),
        Question(
          id: 'eng_7_q5',
          question: 'What are you doing when you put food in your mouth? 🍽️',
          type: QuestionType.multipleChoice,
          options: ['DRINK', 'EAT', 'SLEEP', 'READ'],
          correctAnswer: 'EAT',
        ),
      ],
    ),

    // Level 8: Simple Sentences
    Lesson(
      id: 'eng_8',
      title: 'Reading Sentences',
      description: 'Let\'s read simple sentences!',
      subject: SubjectType.english,
      level: 8,
      starReward: 5,
      questions: [
        Question(
          id: 'eng_8_q1',
          question: 'Complete: The cat is ___',
          type: QuestionType.multipleChoice,
          options: ['BIG', 'FLY', 'WATER', 'TREE'],
          correctAnswer: 'BIG',
        ),
        Question(
          id: 'eng_8_q2',
          question: 'Complete: I can ___',
          type: QuestionType.multipleChoice,
          options: ['RUN', 'CAT', 'BLUE', 'MOTHER'],
          correctAnswer: 'RUN',
        ),
        Question(
          id: 'eng_8_q3',
          question: 'Complete: The sun is ___',
          type: QuestionType.multipleChoice,
          options: ['COLD', 'HOT', 'WET', 'SOFT'],
          correctAnswer: 'HOT',
        ),
        Question(
          id: 'eng_8_q4',
          question: 'Complete: The dog can ___',
          type: QuestionType.multipleChoice,
          options: ['FLY', 'SWIM', 'BARK', 'SING'],
          correctAnswer: 'BARK',
        ),
        Question(
          id: 'eng_8_q5',
          question: 'Complete: I love my ___',
          type: QuestionType.multipleChoice,
          options: ['FAMILY', 'CHAIR', 'BOOK', 'WATER'],
          correctAnswer: 'FAMILY',
        ),
      ],
    ),

    // Level 9: Opposites
    Lesson(
      id: 'eng_9',
      title: 'Opposite Words',
      description: 'Learn words that are opposites!',
      subject: SubjectType.english,
      level: 9,
      starReward: 5,
      questions: [
        Question(
          id: 'eng_9_q1',
          question: 'What is the opposite of BIG?',
          type: QuestionType.multipleChoice,
          options: ['SMALL', 'TALL', 'HEAVY', 'FAST'],
          correctAnswer: 'SMALL',
        ),
        Question(
          id: 'eng_9_q2',
          question: 'What is the opposite of HOT?',
          type: QuestionType.multipleChoice,
          options: ['WARM', 'COLD', 'WET', 'DRY'],
          correctAnswer: 'COLD',
        ),
        Question(
          id: 'eng_9_q3',
          question: 'What is the opposite of HAPPY?',
          type: QuestionType.multipleChoice,
          options: ['GLAD', 'SAD', 'ANGRY', 'TIRED'],
          correctAnswer: 'SAD',
        ),
        Question(
          id: 'eng_9_q4',
          question: 'What is the opposite of FAST?',
          type: QuestionType.multipleChoice,
          options: ['QUICK', 'SLOW', 'STOP', 'GO'],
          correctAnswer: 'SLOW',
        ),
        Question(
          id: 'eng_9_q5',
          question: 'What is the opposite of UP?',
          type: QuestionType.multipleChoice,
          options: ['DOWN', 'TOP', 'HIGH', 'OVER'],
          correctAnswer: 'DOWN',
        ),
      ],
    ),

    // Level 10: Reading Comprehension
    Lesson(
      id: 'eng_10',
      title: 'Story Time',
      description: 'Read a short story and answer questions!',
      subject: SubjectType.english,
      level: 10,
      starReward: 6,
      questions: [
        Question(
          id: 'eng_10_q1',
          question: 'Story: "The cat sat on the mat." Where is the cat?',
          type: QuestionType.multipleChoice,
          options: ['ON THE MAT', 'IN THE BOX', 'UNDER THE BED', 'ON THE ROOF'],
          correctAnswer: 'ON THE MAT',
        ),
        Question(
          id: 'eng_10_q2',
          question: 'Story: "The dog ran fast." What did the dog do?',
          type: QuestionType.multipleChoice,
          options: ['RAN', 'WALKED', 'JUMPED', 'SLEPT'],
          correctAnswer: 'RAN',
        ),
        Question(
          id: 'eng_10_q3',
          question: 'Story: "The sun is bright." What is bright?',
          type: QuestionType.multipleChoice,
          options: ['THE SUN', 'THE MOON', 'THE STAR', 'THE LAMP'],
          correctAnswer: 'THE SUN',
        ),
        Question(
          id: 'eng_10_q4',
          question: 'Story: "Mom baked a cake." Who baked?',
          type: QuestionType.multipleChoice,
          options: ['MOM', 'DAD', 'SISTER', 'BROTHER'],
          correctAnswer: 'MOM',
        ),
        Question(
          id: 'eng_10_q5',
          question: 'Story: "The bird can fly high." What can the bird do?',
          type: QuestionType.multipleChoice,
          options: ['SWIM', 'RUN', 'FLY', 'JUMP'],
          correctAnswer: 'FLY',
        ),
      ],
    ),
  ];
}

