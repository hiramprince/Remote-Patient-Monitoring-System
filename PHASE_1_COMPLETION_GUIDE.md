# PHASE 1 - Project Setup & Environment
## Complete Step-by-Step Execution Guide

**Current Status:** Dependencies configuration complete
**Next Step:** Install Flutter dependencies

---

## Step 8: Install All Dependencies

### Command to Run:
```bash
flutter pub get
```

### Expected Output:
You should see something like this (it may take 2-5 minutes):

```
Running "flutter pub get" in rpmnurseapp...
Resolving dependencies...
  async 2.11.0 (2.13.1 available)
  characters 1.3.0 (1.4.0 available)
  clock 1.1.1 (1.1.2 available)
  collection 1.18.0 (1.19.0 available)
  ... (many packages listed)
  firebase_core 3.0.0
  firebase_auth 5.0.0
  cloud_firestore 5.0.0
  provider 6.1.0
  fl_chart 0.69.0
  ... (more packages)
Got 250 packages
```

### Verification Checklist:
- [ ] Command completes WITHOUT errors
- [ ] You see "Got X packages" at the end
- [ ] No red error messages
- [ ] Takes a few minutes (be patient!)

### What to Do If You See Errors:
If you see any errors like:
```
Error: Unable to download...
Error: version solving failed...
```
**Tell me immediately.** Don't proceed. Give me the full error message.

---

## Step 9: Verify Dependencies Downloaded

### Command to Run:
```bash
ls -la .dart_tool/package_config.json
```

### Expected Output:
```
-rw-r--r-- 1 pc None 12345 Mar 27 15:45 .dart_tool/package_config.json
```

### What This Means:
✅ Dependencies are installed correctly if the file exists

---

## Step 10: Check pubspec.lock File

### Command to Run:
```bash
wc -l pubspec.lock
```

### Expected Output:
```
      350 pubspec.lock
```

(The number might be different, but it should be 300+)

### Verification:
- [ ] File exists and has content
- [ ] Number of lines is substantial (not empty)

---

## Step 11: Create a .gitignore Entry for Firebase

### Command to Run:
```bash
echo "" >> .gitignore
echo "# Firebase Configuration" >> .gitignore
echo "google-services.json" >> .gitignore
echo "GoogleService-Info.plist" >> .gitignore
```

### What This Does:
Prevents sensitive Firebase files from being committed to Git

### Verification:
```bash
cat .gitignore | tail -5
```

### Expected Output:
```
# Firebase Configuration
google-services.json
GoogleService-Info.plist
```

---

## Step 12: Test the App Runs on Emulator/Device

### First, Check What Devices Are Available:
```bash
flutter devices
```

### Expected Output (one of these):

**Option A - Android Emulator Connected:**
```
1 connected device:

emulator-5554 • Android SDK under development • android-x86_64 • Android 14 (API 34)
```

**Option B - Physical Android Device Connected:**
```
1 connected device:

SM-G9730 • Samsung • android-arm64 • Android 13
```

**Option C - No Devices:**
```
0 connected devices
```

### What to Do if No Devices Show:

**If you see "0 connected devices":**
1. Open Android Studio
2. Go to: Tools → Device Manager
3. Create or start an emulator
4. Wait 30-60 seconds for it to boot
5. Then run the command again

**Tell me what you see here before proceeding.**

---

## Step 13: Run the App

### Command to Run:
```bash
flutter run
```

### Expected Output (if device is connected):
```
Launching lib/main.dart on emulator-5554 in debug mode...
...
Flutter run key commands.
h • Show help
q • Quit (terminate the IDE)
w • Dump widget hierarchy to the console
t • Dump rendering tree to the console
L • Dump layer tree to the console
S • Screenshot
U • Hot reload
O • Toggle operating system
P • Toggle the application instruction set as 'profile' mode on Android.

Signing the aab...
Signing the apk using gradle...

✓ Built build/app/outputs/apk/debug/app-debug.apk (12.3MB).
Installing and launching...
Debug service listening on ws://127.0.0.1:49663/kGGbFyMkAMc=/

Vmservice listening on http://127.0.0.1:60385/O4P0SyDI-Wk=/
The Dart VM service is listening on http://127.0.0.1:60385/O4P0SyDI-Wk=/
Mixin run successfully.
```

### On Your Phone/Emulator:
You should see a Flutter demo app with a counter (blue button with a plus sign)

### Verification Checklist:
- [ ] App launches without crashing
- [ ] You see the Flutter counter demo app
- [ ] Blue button with white plus icon visible
- [ ] No red error screens

### If App Crashes:
- Look at the terminal for errors (red text)
- Tell me the exact error message
- Don't proceed until this works

### If App Runs Successfully:
Press `q` to quit the app

### Expected Terminal Response:
```
Quit via "q" or CTRL-C.
Application finished.
```

---

## Step 14: Git - Add All Files

### Command to Run:
```bash
git add .
```

### What This Does:
Stages all project files for commit (no output = success)

### Verification:
```bash
git status
```

### Expected Output:
```
On branch master

No commits yet

Changes to be committed:
  new file:   .gitignore
  new file:   .metadata
  new file:   analysis_options.yaml
  new file:   android/...
  new file:   ios/...
  new file:   lib/config/
  new file:   lib/models/
  new file:   lib/screens/auth/
  new file:   lib/screens/nurse/
  new file:   lib/screens/admin/
  new file:   lib/services/
  new file:   lib/widgets/
  new file:   lib/utils/
  new file:   lib/main.dart
  new file:   pubspec.yaml
  new file:   pubspec.lock
  ... (many more files)
```

### Verification:
- [ ] All files show as green (changes to be committed)
- [ ] No files in red (unstaged)

---

## Step 15: Create Initial Git Commit

### Command to Run:
```bash
git commit -m "PHASE 1: Initial project setup with dependencies"
```

### Expected Output:
```
[master (root-commit) abc1234] PHASE 1: Initial project setup with dependencies
 120 files changed, 15234 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 .metadata
 ... (many files listed)
```

### Verification:
- [ ] Commit message appears
- [ ] Shows "120 files changed" (or similar)
- [ ] No errors in red

---

## Step 16: Verify All Folders Are Present

### Command to Run:
```bash
find lib -type d | sort
```

### Expected Output:
```
lib
lib/config
lib/models
lib/screens
lib/screens/admin
lib/screens/auth
lib/screens/nurse
lib/services
lib/utils
lib/widgets
```

### Verification:
- [ ] All 10 folders exist
- [ ] No extra or missing folders

---

## Step 17: Verify All Dependencies in pubspec.yaml

### Command to Run:
```bash
grep -A 30 "^dependencies:" pubspec.yaml
```

### Expected Output:
```
dependencies:
  flutter:
    sdk: flutter

  # The following adds the Cupertino Icons font to your application.
  # Use with the CupertinoIcons class for iOS style icons.
  cupertino_icons: ^1.0.8

  # Firebase
  firebase_core: ^3.0.0
  firebase_auth: ^5.0.0
  cloud_firestore: ^5.0.0

  # State Management
  provider: ^6.1.0

  # UI Components
  fl_chart: ^0.69.0
  shimmer: ^3.0.0

  # Maps & Location
  google_maps_flutter: ^2.9.0
  geolocator: ^13.0.0
  geocoding: ^3.0.0

  # Networking
  http: ^1.2.0
  web_socket_channel: ^3.0.0

  # Utilities
  intl: ^0.19.0
  cached_network_image: ^3.3.0
```

### Verification:
- [ ] All 15 packages listed
- [ ] No typos in version numbers
- [ ] Firebase packages present
- [ ] State management packages present

---

## Step 18: Check Git Log

### Command to Run:
```bash
git log --oneline
```

### Expected Output:
```
abc1234 PHASE 1: Initial project setup with dependencies
```

### Verification:
- [ ] Commit appears in history
- [ ] Commit message is correct

---

## 🎉 PHASE 1 COMPLETE!

### Final Checklist Before Moving to Phase 2:

- [ ] Flutter 3.38.7+ installed
- [ ] Git initialized with initial commit
- [ ] All 10 folders created in lib/
- [ ] All 15 dependencies added to pubspec.yaml
- [ ] flutter pub get completed successfully
- [ ] App runs on emulator/device without errors
- [ ] .gitignore configured
- [ ] Initial commit made to Git

### Project Status:
```
✅ Flutter project created
✅ Folder structure organized
✅ Dependencies configured
✅ Git repository initialized
✅ App tested and running
✅ Ready for Phase 2
```

---

## When You're Ready for Phase 2:

**Tell me:** "Phase 1 complete, I'm ready for Phase 2"

### Phase 2 Will Include:
- Setting up Firebase project in Firebase Console
- Configuring Android & iOS for Firebase
- Creating Firestore database structure
- Setting up Authentication rules

---

## Troubleshooting Quick Reference

| Problem | Solution |
|---------|----------|
| `flutter pub get` fails | Check internet connection, try `flutter clean` then `flutter pub get` again |
| App won't launch | Make sure Android Emulator/device is running |
| Folders not created | Manually create them with `mkdir lib/foldername` |
| Git not working | Make sure you're in the rpmnurseapp directory |
| Pubspec.yaml errors | Check YAML formatting (indentation must be exact) |
| Dependencies won't install | Delete pubspec.lock, run `flutter pub get` again |

---

**Last Updated:** March 27, 2026
**Phase Status:** Ready to Execute
**Estimated Time:** 15-20 minutes
