#!/bin/bash

# BrainBuddy First-Time Setup and Run Script
# This script helps you set up and run the app for the first time

echo "🧠 BrainBuddy - First Time Setup"
echo "=================================="
echo ""

# Check if Flutter is installed
echo "📋 Step 1: Checking Flutter installation..."
if command -v flutter &> /dev/null; then
    echo "✅ Flutter is installed!"
    flutter --version
else
    echo "❌ Flutter is NOT installed."
    echo ""
    echo "Please install Flutter first using Homebrew:"
    echo ""
    echo "  brew install --cask flutter"
    echo ""
    echo "Then add to your PATH by adding this to ~/.zshrc:"
    echo "  export PATH=\"\$PATH:/opt/homebrew/Caskroom/flutter/latest/flutter/bin\""
    echo ""
    echo "Then run: source ~/.zshrc"
    echo ""
    echo "After installing Flutter, run this script again."
    exit 1
fi

echo ""
echo "📋 Step 2: Running Flutter Doctor..."
flutter doctor

echo ""
echo "📋 Step 3: Installing dependencies..."
cd "$(dirname "$0")"
flutter pub get

if [ $? -ne 0 ]; then
    echo "❌ Failed to install dependencies."
    exit 1
fi

echo ""
echo "✅ Dependencies installed successfully!"
echo ""

echo "📋 Step 4: Checking for available devices..."
flutter devices

echo ""
echo "🚀 Ready to run!"
echo ""
echo "Choose an option:"
echo "  1) List available emulators"
echo "  2) Run the app (will prompt for device)"
echo "  3) Exit"
echo ""
read -p "Enter your choice (1-3): " choice

case $choice in
    1)
        echo ""
        echo "Available emulators:"
        flutter emulators
        echo ""
        echo "To launch an emulator, run:"
        echo "  flutter emulators --launch <emulator_id>"
        echo ""
        echo "Then run: ./run_first_time.sh again and choose option 2"
        ;;
    2)
        echo ""
        echo "🚀 Launching BrainBuddy..."
        echo ""
        flutter run
        ;;
    3)
        echo "👋 Goodbye!"
        exit 0
        ;;
    *)
        echo "Invalid choice. Please run the script again."
        exit 1
        ;;
esac

