# Quick Start Guide

## Getting the App Running in 5 Minutes

### Prerequisites Check
```bash
# 1. Verify Flutter is installed
flutter --version
# Should show Flutter 3.0+

# 2. Verify Android setup
flutter doctor
# All Android checkmarks should be green
```

### Steps

1. **Navigate to project**
   ```bash
   cd /Users/pammela.ng/Desktop/repos/brainbuddy
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Handle fonts (Optional)**
   
   The app references ComicNeue font. You have two options:
   
   **Option A**: Use default fonts (quickest)
   - Remove or comment out the `fonts:` section in `pubspec.yaml`
   
   **Option B**: Add the font
   - Download ComicNeue from Google Fonts
   - Place `.ttf` files in `assets/fonts/`

4. **Start an Android emulator**
   ```bash
   # List available emulators
   flutter emulators
   
   # Start an emulator (replace with your emulator name)
   flutter emulators --launch <emulator_id>
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

That's it! The app should launch on your emulator.

## First Time Using the App

1. The app will create a default user profile automatically
2. Choose English or Math from the home screen
3. Start with Level 1 lessons
4. Complete lessons to unlock higher levels
5. Check your profile to see stars and achievements

## Common First-Run Issues

### "No connected devices"
```bash
# Check connected devices
flutter devices

# If empty, start an emulator or connect a phone
```

### Build errors
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

### Font warnings
- Simply remove the `fonts:` section from `pubspec.yaml` if you don't have the font files

## Project Overview

- **lib/main.dart** - App entry point
- **lib/screens/** - All UI screens
- **lib/data/** - English and Math lesson content
- **lib/models/** - Data structures
- **lib/services/** - Database and lesson management

## Making Your First Change

Try editing a lesson:

1. Open `lib/data/english_lessons.dart`
2. Find Level 1 lesson
3. Change a question text
4. Hot reload (press 'r' in terminal or save in IDE)
5. See your changes instantly!

## Need Help?

- Read the full README.md for detailed documentation
- Check `flutter doctor` for environment issues
- Ensure you're using Flutter 3.0 or higher

