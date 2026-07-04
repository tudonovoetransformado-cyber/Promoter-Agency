#!/bin/bash

# ============================================
# Quick Start Script - Promoter-Agency to APK
# ============================================

set -e

echo "🚀 Starting Promoter-Agency Android Build..."
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Step 1: Install dependencies
echo -e "${BLUE}[1/7]${NC} Installing Node dependencies..."
npm install

# Step 2: Install Capacitor
echo -e "${BLUE}[2/7]${NC} Installing Capacitor packages..."
npm install @capacitor/core @capacitor/cli @capacitor/android

# Step 3: Initialize Capacitor
echo -e "${BLUE}[3/7]${NC} Initializing Capacitor project..."
npx cap init "Facility Connect" com.facilityconnect.app

# Step 4: Build web project
echo -e "${BLUE}[4/7]${NC} Building web project..."
npm run build

# Step 5: Add Android platform
echo -e "${BLUE}[5/7]${NC} Adding Android platform..."
npx cap add android

# Step 6: Sync files
echo -e "${BLUE}[6/7]${NC} Syncing files to Android project..."
npx cap sync

# Step 7: Open in Android Studio
echo -e "${BLUE}[7/7]${NC} Opening Android Studio..."
npx cap open android

echo ""
echo -e "${GREEN}✓ Setup complete!${NC}"
echo ""
echo -e "${YELLOW}Next steps in Android Studio:${NC}"
echo "1. Wait for Gradle indexing to complete"
echo "2. Go to: Build → Build Bundle(s)/APK(s) → Build APK(s)"
echo "3. Find the APK in: android/app/build/outputs/apk/"
echo ""
echo -e "${YELLOW}APK locations:${NC}"
echo "  Debug:   android/app/build/outputs/apk/debug/app-debug.apk"
echo "  Release: android/app/build/outputs/apk/release/app-release.apk"
echo ""
