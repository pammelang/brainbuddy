# BrainBuddy - Early Learning App

A lightweight, offline-first, multilingual learning ecosystem for early literacy and numeracy, designed specifically for Southeast Asia. Built with Flutter for Android.

## Features

### 🎮 Gamified Learning
- **English Lessons**: 10 levels covering letter recognition, simple words, colors, body parts, family words, action words, sentences, opposites, and reading comprehension
- **Math Lessons**: 10 levels covering counting (1-10), addition, subtraction, shapes, number comparison, patterns, and mixed problems
- **Progressive Difficulty**: Lessons unlock as students complete previous levels
- **Star Rewards**: Earn stars based on performance (1-6 stars per lesson)
- **Achievements**: Unlock special achievements for milestones

### 📱 User Experience
- **Child-Friendly Interface**: Colorful, intuitive design for ages 4-8
- **Progress Tracking**: Track completed lessons, scores, and total stars earned
- **Profile System**: Personalized user profiles with statistics
- **Visual Feedback**: Confetti animations, instant feedback on answers
- **Adaptive Learning**: Lessons unlock based on progress

### 🌍 Multilingual Support
Built-in support for:
- English (en)
- Bahasa Indonesia (id)
- Thai (th)
- Tagalog (tl)

Easy to add more languages by extending the localization file.

### 💾 Offline-First Architecture
- **Full Offline Functionality**: All lessons work without internet
- **Local Database**: SQLite for storing user progress and achievements
- **Cached Content**: Lessons cached for instant access
- **Sync-Ready**: Architecture supports future online sync features

## Technical Stack

- **Framework**: Flutter 3.0+
- **Language**: Dart
- **Database**: SQLite (sqflite)
- **State Management**: Provider
- **Local Storage**: SharedPreferences for caching
- **Localization**: Custom localization system with flutter_localizations
- **UI**: Material Design 3

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── lesson.dart          # Lesson and Question models
│   ├── user_progress.dart   # Progress tracking models
│   └── achievement.dart     # Achievement system
├── services/                 # Business logic
│   ├── database_service.dart # SQLite database operations
│   └── lesson_service.dart   # Lesson management
├── providers/                # State management
│   └── app_state_provider.dart
├── screens/                  # UI screens
│   ├── home_screen.dart     # Main navigation
│   ├── subject_screen.dart  # Lesson selection
│   ├── lesson_player_screen.dart # Learning interface
│   └── profile_screen.dart  # User profile & achievements
├── widgets/                  # Reusable components
│   └── lesson_card.dart     # Lesson display card
├── l10n/                     # Localization
│   └── app_localizations.dart
└── data/                     # Content
    ├── english_lessons.dart # English curriculum
    └── math_lessons.dart    # Math curriculum
```

## Getting Started

### Prerequisites

1. **Flutter SDK**: Install Flutter 3.0 or higher
   ```bash
   flutter --version
   ```

2. **Android Studio** or **VS Code** with Flutter extensions

3. **Android SDK**: API level 21 (Android 5.0) or higher

### Installation

1. **Clone the repository**
   ```bash
   cd /Users/pammela.ng/Desktop/repos/brainbuddy
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For Android emulator
   flutter run

   # For specific device
   flutter devices
   flutter run -d <device-id>
   ```

### Building for Production

```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release

# The output will be in:
# build/app/outputs/flutter-apk/app-release.apk
# build/app/outputs/bundle/release/app-release.aab
```

## Content Management

### Adding New Lessons

1. **English Lessons**: Edit `lib/data/english_lessons.dart`
2. **Math Lessons**: Edit `lib/data/math_lessons.dart`

Each lesson follows this structure:

```dart
Lesson(
  id: 'unique_id',
  title: 'Lesson Title',
  description: 'Brief description',
  subject: SubjectType.english, // or SubjectType.math
  level: 1, // 1-10
  starReward: 3, // Stars for completion
  questions: [
    Question(
      id: 'question_id',
      question: 'What is...?',
      type: QuestionType.multipleChoice,
      options: ['Option A', 'Option B', 'Option C', 'Option D'],
      correctAnswer: 'Option A',
      hint: 'Optional hint text',
      points: 10,
    ),
  ],
)
```

### Adding New Languages

1. Edit `lib/l10n/app_localizations.dart`
2. Add your language code to `_localizedValues` map
3. Add the locale to `supportedLocales` in `main.dart`

Example:
```dart
'vi': { // Vietnamese
  'app_name': 'BrainBuddy',
  'welcome': 'Chào mừng đến với BrainBuddy!',
  // ... add all other keys
}
```

## Database Schema

### user_profile
- id (TEXT PRIMARY KEY)
- name (TEXT)
- avatarAsset (TEXT)
- totalStars (INTEGER)
- currentLevel (INTEGER)
- createdAt (TEXT)
- preferredLanguage (TEXT)

### user_progress
- userId (TEXT)
- lessonId (TEXT)
- score (INTEGER)
- starsEarned (INTEGER)
- completed (INTEGER)
- lastAttempt (TEXT)
- attempts (INTEGER)

### achievements
- id (TEXT PRIMARY KEY)
- type (TEXT)
- title (TEXT)
- description (TEXT)
- iconAsset (TEXT)
- requiredValue (INTEGER)
- unlocked (INTEGER)
- unlockedAt (TEXT)

## Customization

### Changing Theme Colors

Edit `lib/main.dart`:

```dart
theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blue, // Change this
    brightness: Brightness.light,
  ),
  // ...
)
```

### Adjusting Difficulty

Modify in `lib/models/lesson.dart`:

```dart
Lesson(
  requiredScore: 70, // Percentage needed to pass (default: 70)
  starReward: 3,     // Max stars for perfect score
  // ...
)
```

### Star Calculation Logic

In `lib/screens/lesson_player_screen.dart`:

```dart
final starsEarned = passed
    ? (percentage >= 90 ? lesson.starReward : 
       percentage >= 70 ? lesson.starReward - 1 : 1)
    : 0;
```

## Phase 2 Features (Future)

- **Facilitator App**: Separate app for teachers/facilitators
- **Data Dashboard**: Analytics and reporting
- **Sync System**: Cloud synchronization when online
- **AI Integration**: Personalized learning paths
- **Speech Features**: Text-to-speech and speech recognition
- **Content Recommendations**: AI-powered content suggestions
- **Offline Media**: Audio pronunciation guides

## Testing

```bash
# Run tests
flutter test

# Run with coverage
flutter test --coverage
```

## Troubleshooting

### Common Issues

1. **"No connected devices"**
   - Ensure Android emulator is running or device is connected
   - Run `flutter devices` to check

2. **Build failures**
   - Clean build: `flutter clean`
   - Reinstall dependencies: `flutter pub get`
   - Check Flutter version: `flutter doctor`

3. **Database issues**
   - App data persists in device storage
   - Clear app data to reset: Settings > Apps > BrainBuddy > Clear Data

4. **Missing fonts**
   - The app references ComicNeue font in pubspec.yaml
   - Either add the font files to `assets/fonts/` or remove font references

## Performance Optimization

- Lessons are cached after first load
- Database queries are optimized with indexes
- Images should be compressed and optimized
- Animations use hardware acceleration

## Contributing

To add new content:
1. Create lessons in `lib/data/`
2. Follow existing lesson structure
3. Test thoroughly with target age group
4. Ensure translations for all supported languages

## License

Copyright © 2025 BrainBuddy. All rights reserved.

## Contact & Support

For questions about this MVP implementation or to request features, please refer to the product brief.

---

**Built for Southeast Asia's learners** 🌏📚✨

