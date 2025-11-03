# BrainBuddy Testing Guide

## Manual Testing Checklist

### 🚀 First Launch

- [ ] App starts without crashes
- [ ] Loading screen shows BrainBuddy logo
- [ ] Default user profile is created
- [ ] Home screen displays with 0 stars
- [ ] English and Math cards are visible and tappable

### 📚 English Lessons

#### Level 1: Learning Letters A-E
- [ ] Lesson card shows 0/3 stars initially
- [ ] Tap lesson to start
- [ ] Question 1/5 displays correctly
- [ ] 4 answer options are visible
- [ ] Selecting answer shows feedback (green/red)
- [ ] Correct answer adds points
- [ ] "Next" button appears after selection
- [ ] Progress bar updates (20% per question)
- [ ] All 5 questions complete
- [ ] Results dialog shows score and stars
- [ ] Confetti plays on success (≥70%)
- [ ] Stars update in lesson card
- [ ] User profile total stars updates

#### Level 2-10
- [ ] Level 2 unlocks after Level 1 completion
- [ ] Locked levels show lock icon
- [ ] Tapping locked lesson does nothing
- [ ] Each subject has unique content
- [ ] All questions are answerable

### 🔢 Math Lessons

#### Level 1: Counting 1-5
- [ ] Math lessons independent from English
- [ ] Emoji symbols display correctly
- [ ] Counting questions work properly
- [ ] Scoring system works

#### Level 2-10
- [ ] Progressive unlocking works
- [ ] Addition questions calculate correctly
- [ ] Subtraction questions calculate correctly
- [ ] Shape questions display
- [ ] Pattern questions work

### 🏆 Gamification

#### Stars System
- [ ] 90-100% score = full stars
- [ ] 70-89% score = reduced stars
- [ ] <70% score = 0 stars, must retry
- [ ] Stars accumulate in profile
- [ ] Star count shows on home screen

#### Achievements
- [ ] "First Steps" unlocks after 1 lesson
- [ ] "Learning Streak" unlocks after 10 lessons
- [ ] "Perfect Score" unlocks on 100% score
- [ ] "Star Collector" unlocks at 50 stars
- [ ] Achievement notifications appear
- [ ] Unlocked achievements show checkmark
- [ ] Locked achievements show lock icon

### 👤 Profile Screen

- [ ] User name displays (default: "Learner")
- [ ] Total stars correct
- [ ] Lessons completed count correct
- [ ] Current level displays
- [ ] Achievement list shows all 6
- [ ] Unlocked achievements highlighted
- [ ] Settings icon in app bar

### 🌍 Multilingual Support

#### English (Default)
- [ ] All text displays in English
- [ ] UI labels correct
- [ ] Lesson content in English

#### Bahasa Indonesia
- [ ] Settings > Language > Bahasa Indonesia
- [ ] UI updates to Indonesian
- [ ] Proper translations display
- [ ] App remembers language choice

#### Thai
- [ ] Thai language selection works
- [ ] Thai text displays correctly
- [ ] All UI elements translated

#### Tagalog
- [ ] Tagalog language selection works
- [ ] Translations appear
- [ ] Text readable

#### Language Persistence
- [ ] Close and reopen app
- [ ] Selected language persists
- [ ] Database stores preference

### 💾 Offline Functionality

#### No Internet Required
- [ ] Turn off WiFi and mobile data
- [ ] App launches normally
- [ ] All lessons accessible
- [ ] Progress saves correctly
- [ ] Achievements unlock
- [ ] Language changes work

#### Data Persistence
- [ ] Complete a lesson
- [ ] Close app completely
- [ ] Reopen app
- [ ] Progress is saved
- [ ] Stars remain
- [ ] Achievements persist

### 🎨 UI/UX Testing

#### Visual Design
- [ ] Colors are vibrant and appealing
- [ ] Text is large and readable
- [ ] Buttons are easy to tap
- [ ] Cards have proper spacing
- [ ] No text overflow issues
- [ ] Icons display correctly

#### Navigation
- [ ] Back button works everywhere
- [ ] Bottom navigation switches tabs
- [ ] Subject selection returns to home
- [ ] Lesson completion returns to list
- [ ] No dead-end screens

#### Animations
- [ ] Progress bar animates smoothly
- [ ] Confetti plays on lesson complete
- [ ] Card elevation on tap
- [ ] Smooth transitions between screens
- [ ] Loading indicators work

### 🔄 Edge Cases

#### Lesson Retry
- [ ] Fail a lesson (<70%)
- [ ] "Try Again" button appears
- [ ] Tapping retry restarts lesson
- [ ] Questions randomize (if implemented)
- [ ] Previous score not counted

#### Rapid Tapping
- [ ] Tap answer buttons rapidly
- [ ] Only one selection registers
- [ ] No duplicate submissions
- [ ] App doesn't crash

#### Mid-Lesson Exit
- [ ] Start a lesson
- [ ] Press back during lesson
- [ ] Return to lesson list
- [ ] Progress not saved (expected)
- [ ] Can restart lesson

#### Multiple Sessions
- [ ] Complete 5 lessons in a row
- [ ] Check profile updates
- [ ] Verify star accumulation
- [ ] Test achievement unlocking

### 📊 Performance Testing

#### App Launch
- [ ] Cold start < 5 seconds
- [ ] Warm start < 2 seconds
- [ ] No visible lag

#### Lesson Loading
- [ ] Instant lesson start
- [ ] No loading delays
- [ ] Smooth question transitions

#### Memory Usage
- [ ] Monitor memory in Android Studio
- [ ] Should stay under 200MB
- [ ] No memory leaks over time

#### Battery Impact
- [ ] Run for 30 minutes
- [ ] Battery drain acceptable
- [ ] Device doesn't overheat

### 🐛 Bug Hunting

#### Critical Issues
- [ ] App crashes
- [ ] Data loss
- [ ] Unresponsive UI
- [ ] Cannot complete lessons
- [ ] Score calculation errors

#### Major Issues
- [ ] Wrong translations
- [ ] Achievements not unlocking
- [ ] Progress not saving
- [ ] Locked levels accessible
- [ ] Star count incorrect

#### Minor Issues
- [ ] UI alignment issues
- [ ] Color inconsistencies
- [ ] Animation glitches
- [ ] Minor text errors
- [ ] Layout issues on different screens

## Device Testing Matrix

Test on various Android devices:

| Device Type | Screen Size | Android Version | Priority |
|-------------|-------------|-----------------|----------|
| Phone (small) | 4.5" | Android 5.0 | Medium |
| Phone (medium) | 5.5" | Android 8.0 | High |
| Phone (large) | 6.5" | Android 11+ | High |
| Tablet (7") | 7" | Android 10+ | Low |
| Tablet (10") | 10" | Android 11+ | Medium |

## Automated Testing Commands

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/models/lesson_test.dart

# Integration tests
flutter drive --target=test_driver/app.dart
```

## Accessibility Testing

- [ ] Large text mode works
- [ ] High contrast mode readable
- [ ] Color blind friendly (test with simulators)
- [ ] Voiceover/TalkBack compatible (if implemented)

## User Testing (Ages 4-8)

### Observation Checklist
- [ ] Child can navigate without help
- [ ] Understands star system
- [ ] Enjoys the gamification
- [ ] Completes lessons successfully
- [ ] Understands feedback
- [ ] Wants to continue playing

### Questions to Ask
1. "Was that fun?"
2. "What did you learn?"
3. "What was hard?"
4. "What would make it better?"
5. "Do you want to play more?"

## Regression Testing

After any code changes, test:
1. Lesson completion flow
2. Progress saving
3. Achievement unlocking
4. Language switching
5. Navigation flow

## Test Data Reset

To start fresh testing:
1. Uninstall app
2. Reinstall
3. Or: Settings > Apps > BrainBuddy > Clear Data

## Known Issues (Document Any Found)

| Issue | Severity | Steps to Reproduce | Status |
|-------|----------|-------------------|--------|
| Example: Font warning | Minor | Launch app | Open (expected) |
|  |  |  |  |

## Test Sign-Off

**Tested By**: ___________________

**Date**: ___________________

**Device**: ___________________

**Android Version**: ___________________

**Test Result**: ☐ PASS  ☐ FAIL  ☐ PASS WITH ISSUES

**Notes**:
___________________________________________
___________________________________________
___________________________________________

## Quick Smoke Test (5 minutes)

For rapid verification:
1. ✅ App launches
2. ✅ English Level 1 starts
3. ✅ Complete 5 questions
4. ✅ See results and stars
5. ✅ Check profile shows stars
6. ✅ Math Level 1 starts
7. ✅ Change language in settings
8. ✅ Close and reopen app

If all pass: ✅ Build is healthy

---

**Last Updated**: November 2025

