# Complete Setup Instructions for BrainBuddy

## 🎯 Quick Overview
This guide will help you install Flutter and run the BrainBuddy app locally on your Mac.

---

## Step 1: Install Flutter

### Option A: Using Homebrew (Recommended - You have this!)

```bash
# Install Flutter
brew install --cask flutter

# Add Flutter to your PATH (add to ~/.zshrc)
echo 'export PATH="$PATH:/opt/homebrew/Caskroom/flutter/latest/flutter/bin"' >> ~/.zshrc

# Reload your shell
source ~/.zshrc

# Verify installation
flutter --version
```

### Option B: Manual Installation (Alternative)

```bash
# Download Flutter SDK
cd ~/development
git clone https://github.com/flutter/flutter.git -b stable

# Add to PATH
echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc
source ~/.zshrc

# Verify
flutter --version
```

---

## Step 2: Run Flutter Doctor

This checks what else you need:

```bash
flutter doctor
```

You'll see a checklist like:
```
Doctor summary (to see all details, run flutter doctor -v):
[✓] Flutter (Channel stable, 3.x.x)
[✗] Android toolchain - develop for Android devices
[✓] Xcode - develop for iOS and macOS
[✓] Chrome - develop for the web
[✗] Android Studio (not installed)
```

---

## Step 3: Install Android Studio

BrainBuddy is an Android app, so you need Android Studio:

### Download and Install

1. **Download Android Studio**
   - Go to: https://developer.android.com/studio
   - Download for macOS
   - Install the `.dmg` file

2. **Open Android Studio**
   - Launch Android Studio
   - Complete the setup wizard
   - It will download Android SDK automatically

3. **Install Required Components**
   ```
   Android Studio > Settings > Appearance & Behavior > System Settings > Android SDK
   ```
   
   Make sure these are checked:
   - ✅ Android SDK Platform 34
   - ✅ Android SDK Build-Tools
   - ✅ Android Emulator
   - ✅ Android SDK Platform-Tools

---

## Step 4: Accept Android Licenses

```bash
flutter doctor --android-licenses
```

Press `y` to accept all licenses.

---

## Step 5: Create an Android Emulator

### Using Android Studio (Easiest):

1. Open Android Studio
2. Click **More Actions** > **Virtual Device Manager**
3. Click **Create Device**
4. Choose a phone (e.g., "Pixel 7")
5. Download a system image (e.g., "Tiramisu" - API 33)
6. Click **Finish**

### Using Command Line:

```bash
# List available devices
flutter emulators

# Create a new emulator
flutter emulators --create

# Or launch existing one
flutter emulators --launch <emulator_id>
```

---

## Step 6: Install Dependencies for BrainBuddy

```bash
# Navigate to project
cd /Users/pammela.ng/Desktop/repos/brainbuddy

# Install Flutter packages
flutter pub get
```

---


## Step 7: Run the App! 🎉

### Start Emulator

```bash
# List available emulators
flutter emulators

# Start an emulator
flutter emulators --launch <emulator_id>
```

### Run the App

```bash
# Make sure you're in the project directory
cd /Users/pammela.ng/Desktop/repos/brainbuddy

# Run the app
flutter run
```

Or if you have multiple devices:

```bash
# Check connected devices
flutter devices

# Run on specific device
flutter run -d <device_id>
```

---

## 🎮 What to Expect

When the app launches:

1. **Loading Screen**: Shows BrainBuddy logo with brain emoji 🧠
2. **Home Screen**: Two colorful cards - English 📚 and Math 🔢
3. **Tap English**: See 10 lesson levels
4. **Tap Level 1**: Start the first lesson
5. **Answer Questions**: 5 questions about letters A-E
6. **See Results**: Confetti 🎉 and stars ⭐
7. **Profile Tab**: Check your achievements and progress

---

## 🔧 Troubleshooting

### "No devices found"

```bash
# Check if emulator is running
flutter devices

# If empty, start emulator
flutter emulators --launch <emulator_id>
```

### "Build failed"

```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

### "Font not found" warning

- Remove the `fonts:` section from `pubspec.yaml` (see Step 7)

### "Android licenses not accepted"

```bash
flutter doctor --android-licenses
# Press 'y' for all
```

### "Unable to locate Android SDK"

```bash
# Set Android SDK path
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/tools
export PATH=$PATH:$ANDROID_HOME/platform-tools

# Add to ~/.zshrc to make permanent
```

---

## 📱 Using a Physical Android Device (Alternative)

1. **Enable Developer Mode on your Android phone**:
   - Settings > About Phone
   - Tap "Build Number" 7 times
   
2. **Enable USB Debugging**:
   - Settings > Developer Options
   - Turn on "USB Debugging"
   
3. **Connect via USB**:
   ```bash
   # Check device is connected
   flutter devices
   
   # Run on device
   flutter run
   ```

---

## 🎯 Quick Command Reference

```bash
# Check Flutter setup
flutter doctor

# List emulators
flutter emulators

# Start emulator
flutter emulators --launch <emulator_id>

# Check connected devices
flutter devices

# Install dependencies
flutter pub get

# Run app
flutter run

# Run with hot reload
flutter run --hot

# Build APK
flutter build apk --release

# Clean build
flutter clean

# Show logs
flutter logs
```

---

## ⚡ Development Tips

### Hot Reload
While the app is running, press `r` to hot reload changes instantly!

### Hot Restart
Press `R` for full restart

### Open DevTools
Press `d` to open Flutter DevTools

### View Logs
The terminal shows all logs while running

---

## 🆘 Getting Help

If something doesn't work:

1. **Run Flutter Doctor**
   ```bash
   flutter doctor -v
   ```
   This shows detailed diagnostics

2. **Check Flutter Version**
   ```bash
   flutter --version
   ```
   Should be 3.0 or higher

3. **Update Flutter**
   ```bash
   flutter upgrade
   ```

4. **Clear Cache**
   ```bash
   flutter clean
   flutter pub cache repair
   ```

---

## ✅ Verification Checklist

Before running the app, make sure:

- [ ] Flutter is installed (`flutter --version` works)
- [ ] Android Studio is installed
- [ ] Android SDK is installed
- [ ] Android licenses accepted (`flutter doctor --android-licenses`)
- [ ] At least one emulator created
- [ ] Dependencies installed (`flutter pub get`)
- [ ] Font section removed or font files added

---

## 🚀 One-Command Run (After Setup)

Once everything is set up, running the app is just:

```bash
cd /Users/pammela.ng/Desktop/repos/brainbuddy && flutter run
```

That's it! 🎉

---

## 📚 Useful Resources

- Flutter Docs: https://docs.flutter.dev/get-started/install/macos
- Android Studio: https://developer.android.com/studio
- Flutter Emulator Guide: https://docs.flutter.dev/get-started/install/macos#set-up-the-android-emulator
- Flutter DevTools: https://docs.flutter.dev/development/tools/devtools/overview

---

**Next Steps After First Run:**
1. Try completing an English lesson
2. Check the Profile tab to see your stars
3. Try switching languages in Settings
4. Complete 10 lessons to unlock an achievement!

Happy coding! 🎓✨

