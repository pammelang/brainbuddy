# 🚀 First Time Run - Quick Guide

## The Fastest Way to Get BrainBuddy Running

### If You Have Flutter Already Installed

```bash
cd /Users/pammela.ng/Desktop/repos/brainbuddy
flutter pub get
flutter run
```

That's it! 🎉

---

## If You DON'T Have Flutter Yet

### 1️⃣ Install Flutter (5 minutes)

```bash
# Using Homebrew (you have this!)
brew install --cask flutter

# Add Flutter to your PATH
echo 'export PATH="$PATH:/opt/homebrew/Caskroom/flutter/latest/flutter/bin"' >> ~/.zshrc

# Reload your shell
source ~/.zshrc

# Verify it worked
flutter --version
```

### 2️⃣ Install Android Studio (10 minutes)

1. Download from: https://developer.android.com/studio
2. Install the `.dmg` file
3. Open Android Studio and complete the setup wizard
4. It will automatically download Android SDK

### 3️⃣ Accept Android Licenses (1 minute)

```bash
flutter doctor --android-licenses
# Press 'y' for all prompts
```

### 4️⃣ Create an Android Emulator (3 minutes)

**In Android Studio:**
- Click **More Actions** → **Virtual Device Manager**
- Click **Create Device**
- Choose "Pixel 7" or any phone
- Download a system image (e.g., API 33)
- Click **Finish**

**Or via command line:**
```bash
flutter emulators --create
```

### 5️⃣ Run BrainBuddy (30 seconds)

```bash
cd /Users/pammela.ng/Desktop/repos/brainbuddy

# Install dependencies
flutter pub get

# Start the emulator
flutter emulators --launch <emulator_id>

# Run the app
flutter run
```

---

## 🎯 Using the Helper Script

I've created a helper script for you:

```bash
cd /Users/pammela.ng/Desktop/repos/brainbuddy
./run_first_time.sh
```

This script will:
1. Check if Flutter is installed
2. Install dependencies
3. Show available devices
4. Launch the app

---

## 🎮 What You'll See

When the app launches successfully:

```
┌─────────────────────────────┐
│     🧠 BrainBuddy           │
│        Loading...           │
└─────────────────────────────┘
         ↓
┌─────────────────────────────┐
│   Welcome to BrainBuddy!    │
│   ⭐ 0 Stars                │
│                             │
│  ┌──────────┬──────────┐   │
│  │ English  │  Math    │   │
│  │   📚     │   🔢     │   │
│  └──────────┴──────────┘   │
└─────────────────────────────┘
         ↓
    Tap English
         ↓
┌─────────────────────────────┐
│   English Lessons           │
│                             │
│  Level 1 ⭐⭐⭐            │
│  Learning Letters A-E       │
│                             │
│  Level 2 🔒 (Locked)       │
└─────────────────────────────┘
```

---

## ⚡ Hot Reload - Live Coding

While the app is running:
- Press **`r`** → Hot reload (instant updates)
- Press **`R`** → Hot restart (full restart)
- Press **`q`** → Quit

Try it:
1. Run the app
2. Open `lib/data/english_lessons.dart`
3. Change a question text
4. Press `r` in the terminal
5. See the change instantly! ✨

---

## 🐛 Troubleshooting

### "Flutter command not found"
```bash
# Check if Flutter is in PATH
echo $PATH

# Add Flutter manually
export PATH="$PATH:/opt/homebrew/Caskroom/flutter/latest/flutter/bin"
```

### "No devices found"
```bash
# List emulators
flutter emulators

# Start one
flutter emulators --launch <emulator_id>

# Or use a physical Android phone:
# 1. Enable Developer Mode (tap Build Number 7 times)
# 2. Enable USB Debugging
# 3. Connect via USB
# 4. Run: flutter devices
```

### "Build failed"
```bash
flutter clean
flutter pub get
flutter run
```

### "Android licenses not accepted"
```bash
flutter doctor --android-licenses
# Press 'y' for all
```

---

## 📱 Using Your Android Phone (Alternative)

If you don't want to use an emulator:

1. **On your Android phone:**
   - Go to Settings → About Phone
   - Tap "Build Number" 7 times (enables Developer Mode)
   - Go to Settings → Developer Options
   - Turn on "USB Debugging"

2. **Connect to Mac:**
   - Connect phone via USB cable
   - Allow USB debugging on phone

3. **Run app:**
   ```bash
   flutter devices  # Should show your phone
   flutter run
   ```

---

## ✅ Quick Checklist

Before running, make sure you have:

- [ ] Flutter installed (`flutter --version` works)
- [ ] Android Studio installed
- [ ] Android licenses accepted
- [ ] An emulator created OR phone connected
- [ ] Dependencies installed (`flutter pub get`)

Then just run:
```bash
cd /Users/pammela.ng/Desktop/repos/brainbuddy
flutter run
```

---

## 🎓 First Steps in the App

1. **Home Screen**: See English and Math options
2. **Tap English**: View all 10 levels
3. **Tap Level 1**: Start "Learning Letters A-E"
4. **Answer 5 Questions**: Get instant feedback
5. **See Results**: Confetti 🎉 and stars ⭐
6. **Profile Tab**: Check your progress and achievements

---

## 📚 Where to Go Next

- **`README.md`** - Full technical documentation
- **`SETUP_INSTRUCTIONS.md`** - Detailed setup guide
- **`PROJECT_SUMMARY.md`** - Feature overview
- **`TESTING_GUIDE.md`** - Test the app thoroughly

---

## 🆘 Need Help?

Run Flutter Doctor for diagnostics:
```bash
flutter doctor -v
```

This shows what's installed and what's missing.

---

**Total Setup Time**: 15-20 minutes (first time)

**Run Time After Setup**: 30 seconds

Happy coding! 🎉✨

