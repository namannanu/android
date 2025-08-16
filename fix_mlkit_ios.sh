#!/bin/bash

# Fix ML Kit iOS Build Issues
# This script addresses the common "MLKitFaceDetection.h file not found" error

echo "🔧 Fixing ML Kit iOS Build Issues..."

# Navigate to project directory
cd "/Users/mrmad/adminthrill/Thrillathon"

# 1. Clean everything
echo "🧹 Cleaning project..."
flutter clean
cd ios
rm -rf Pods Podfile.lock
cd ..

# 2. Get dependencies
echo "📦 Getting Flutter dependencies..."
flutter pub get

# 3. Install pods
echo "🍎 Installing iOS pods..."
cd ios
pod install --repo-update
cd ..

# 4. Try to build
echo "🔨 Attempting iOS build..."
flutter build ios --no-codesign

echo "✅ Script completed. Check build output above."
