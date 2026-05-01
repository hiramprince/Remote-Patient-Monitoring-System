# PHASE 2 - Firebase Configuration
## Complete Step-by-Step Execution Guide

**Current Status:** Phase 1 Complete
**Duration:** 1 Day
**Estimated Hours:** 2-3 hours

---

## Prerequisites
- Web browser (Chrome recommended)
- Google Account (Gmail)
- Terminal open in project directory

---

## Step 1: Open Firebase Console

### Action:
Open your web browser and go to:
```
https://console.firebase.google.com/
```

### What You Should See:
- Firebase logo at top left
- "Add project" button (blue)
- List of existing projects (if any)

### Verification:
- [ ] Page loaded successfully
- [ ] You're logged into your Google account

### If Not Logged In:
Click "Sign in" and use your Google account

---

## Step 2: Create New Firebase Project

### Action:
1. Click **"Add project"** button

### What You Should See:
A dialog box with:
- "Let's start with a name for your project"
- Text input field
- Project ID preview below the input

### Action:
2. Type in the text field:
```
RPM Nurse App
```

3. Click **Continue**

### What You Should See:
"Enable Google Analytics for this project" screen with a toggle switch

### Action:
4. Toggle the switch to **OFF** (grey color)
5. Click **Create project**

### What You Should See:
- Loading animation
- "Creating your project..." message
- Progress indicators (3 steps)
- Takes 30-60 seconds

### Final Result:
- Green checkmark with "Your new project is ready"
- **Continue** button

### Action:
6. Click **Continue**

### What You Should See:
Firebase project dashboard with:
- Project name "RPM Nurse App" at top
- "Get started by adding Firebase to your app" section
- Icons for iOS, Android, Web, Unity, Flutter

### Verification:
- [ ] Project dashboard is visible
- [ ] Project name shows "RPM Nurse App"
- [ ] You see platform icons (iOS, Android, Web, etc.)

---

## Step 3: Register Android App

### Action:
1. Click the **Android icon** (green robot icon)

### What You Should See:
"Add Firebase to your Android app" page with form fields:
- Android package name (required)
- App nickname (optional)
- Debug signing certificate SHA-1 (optional)

### Action:
2. In "Android package name" field, type EXACTLY:
```
com.example.rpmnurseapp
```

**IMPORTANT:** This MUST match your Flutter app's package name exactly!

3. Leave "App nickname" empty
4. Leave "Debug signing certificate" empty
5. Click **Register app**

### What You Should See:
"Download and then add config file" section with:
- Download google-services.json button
- Instructions about where to place the file

### Verification:
- [ ] "Download google-services.json" button is visible
- [ ] Instructions mention "android/app" folder

---

## Step 4: Download google-services.json

### Action:
1. Click **Download google-services.json** button

### What You Should See:
- File download starts
- File saves to your Downloads folder
- File name: `google-services.json`

### Verification:
Check your Downloads folder for the file:
- [ ] File exists: `google-services.json`
- [ ] File size is around 1-3 KB

---

## Step 5: Copy google-services.json to Project

### Action:
1. Open File Explorer
2. Navigate to: `Downloads` folder
3. Find `google-services.json`
4. **Copy** the file (Ctrl+C)
5. Navigate to:
```
C:\Users\pc\Desktop\Education\Fourth Year\FYP\RPM\RPM_APP\rpmnurseapp\android\app\
```
6. **Paste** the file (Ctrl+V)

### Terminal Verification Command:
```bash
ls -la android/app/google-services.json
```

### Expected Output:
```
-rw-r--r-- 1 pc None 2543 Mar 27 16:30 android/app/google-services.json
```

### What This Confirms:
- [ ] File exists in correct location
- [ ] File has content (size > 0)

### If You See "No such file or directory":
The file was not copied correctly. Try again.

---

## Step 6: Continue Firebase Console Setup

### Action (Back in Browser):
1. Click **Next** button

### What You Should See:
"Add Firebase SDK" section with code snippets

### Action:
2. Click **Next** again (we already added dependencies in Phase 1)

### What You Should See:
"Next steps" section

### Action:
3. Click **Continue to console**

### What You Should See:
Firebase project dashboard with your Android app listed

### Verification:
- [ ] Dashboard shows "1 app" under your project
- [ ] Android app icon visible with package name

---

## Step 7: Enable Email/Password Authentication

### Action:
1. In left sidebar, click **Build** to expand menu
2. Click **Authentication**

### What You Should See:
Authentication page with:
- "Get started" button OR
- Sign-in providers list (if already set up)

### Action:
3. Click **Get started** (if visible)

### What You Should See:
"Sign-in method" tab with list of providers:
- Email/Password
- Phone
- Google
- Facebook
- etc.

### Action:
4. Click on **Email/Password** row

### What You Should See:
Modal/dialog with:
- "Email/Password" title
- Enable toggle switch
- Email link toggle switch

### Action:
5. Toggle the first switch **ON** (Enable)
6. Leave "Email link" OFF
7. Click **Save**

### What You Should See:
- Return to providers list
- Email/Password row now shows "Enabled" with green status

### Verification:
- [ ] Email/Password shows "Enabled"
- [ ] Green checkmark or "Enabled" text visible

---

## Step 8: Create Test Users

### Action:
1. Click **Users** tab (next to Sign-in method)

### What You Should See:
Empty users table with columns:
- Identifier
- Providers
- Created
- Signed In
- User UID

### Action:
2. Click **Add user** button

### What You Should See:
"Add a user" dialog with:
- Email field
- Password field

### Action:
3. Enter:
```
Email: nurse1@rpm.com
Password: nurse123
```
4. Click **Add user**

### What You Should See:
User added to the table

### Repeat for More Users:

**User 2:**
- Click **Add user**
- Email: `nurse2@rpm.com`
- Password: `nurse123`
- Click **Add user**

**User 3:**
- Click **Add user**
- Email: `admin@rpm.com`
- Password: `admin123`
- Click **Add user**

**User 4:**
- Click **Add user**
- Email: `testuser@rpm.com`
- Password: `test123`
- Click **Add user**

### What You Should See:
Table with 4 users listed:
| Email | Provider |
|-------|----------|
| nurse1@rpm.com | password |
| nurse2@rpm.com | password |
| admin@rpm.com | password |
| testuser@rpm.com | password |

### Verification:
- [ ] 4 users in the table
- [ ] All show "password" as provider
- [ ] No error messages

---

## Step 9: Create Firestore Database

### Action:
1. In left sidebar, click **Firestore Database** (under Build)

### What You Should See:
"Create database" page with button

### Action:
2. Click **Create database**

### What You Should See:
"Create database" modal with:
- "Start in production mode" option
- "Start in test mode" option

### Action:
3. Select **Start in test mode**
4. Click **Next**

### What You Should See:
"Set Cloud Firestore location" page with dropdown

### Action:
5. Select location closest to you (e.g., `nam5 (us-central)` or your region)
6. Click **Enable**

### What You Should See:
- Loading indicator
- "Provisioning Cloud Firestore..." message
- Takes 30-60 seconds

### Final Result:
Empty Firestore console with:
- "Start collection" button
- Data/Rules/Indexes/Usage tabs

### Verification:
- [ ] Firestore console is visible
- [ ] "Start collection" button visible
- [ ] No error messages

---

## Step 10: Create "users" Collection

### Action:
1. Click **Start collection**

### What You Should See:
"Start a collection" dialog with:
- Collection ID field
- Parent path showing

### Action:
2. In "Collection ID" field, type:
```
users
```
3. Click **Next**

### What You Should See:
"Add its first document" dialog with:
- Document ID field (with Auto-ID button)
- Fields section

### Action:
4. Click **Auto-ID** button (fills in random ID)

5. Add fields one by one:

**Field 1:**
- Field: `email`
- Type: `string`
- Value: `nurse1@rpm.com`
- Click **Add field** (+ icon)

**Field 2:**
- Field: `role`
- Type: `string`
- Value: `nurse`
- Click **Add field**

**Field 3:**
- Field: `name`
- Type: `string`
- Value: `Sarah Johnson`

6. Click **Save**

### What You Should See:
- Left panel shows "users" collection
- Middle panel shows document with random ID
- Right panel shows the 3 fields you added

### Verification:
- [ ] "users" collection visible in left panel
- [ ] Document has 3 fields (email, role, name)

---

## Step 11: Create "patients" Collection

### Action:
1. Click **Start collection** (in left panel, next to project name)

### What You Should See:
"Start a collection" dialog

### Action:
2. Collection ID: `patients`
3. Click **Next**
4. Click **Auto-ID**

5. Add fields:

**Field 1:**
- Field: `name`
- Type: `string`
- Value: `John Doe`
- Click **Add field**

**Field 2:**
- Field: `age`
- Type: `number`
- Value: `65`
- Click **Add field**

**Field 3:**
- Field: `gender`
- Type: `string`
- Value: `Male`
- Click **Add field**

**Field 4:**
- Field: `room`
- Type: `string`
- Value: `101`
- Click **Add field**

**Field 5:**
- Field: `medicalCondition`
- Type: `string`
- Value: `Post-operative monitoring`
- Click **Add field**

**Field 6:**
- Field: `assignedNurse`
- Type: `string`
- Value: `nurse1@rpm.com`
- Click **Add field**

**Field 7:**
- Field: `status`
- Type: `string`
- Value: `Stable`

6. Click **Save**

### Verification:
- [ ] "patients" collection visible
- [ ] Document has 7 fields

---

## Step 12: Create "vitals" Collection

### Action:
1. Click **Start collection**
2. Collection ID: `vitals`
3. Click **Next**
4. Click **Auto-ID**

5. Add fields:

**Field 1:**
- Field: `patientId`
- Type: `string`
- Value: `patient001`
- Click **Add field**

**Field 2:**
- Field: `heartRate`
- Type: `number`
- Value: `78`
- Click **Add field**

**Field 3:**
- Field: `breathingRate`
- Type: `number`
- Value: `16`
- Click **Add field**

**Field 4:**
- Field: `temperature`
- Type: `number`
- Value: `37.2`
- Click **Add field**

**Field 5:**
- Field: `timestamp`
- Type: `timestamp`
- Value: (select current date/time)

6. Click **Save**

### Verification:
- [ ] "vitals" collection visible
- [ ] Document has 5 fields

---

## Step 13: Create "activity_logs" Collection

### Action:
1. Click **Start collection**
2. Collection ID: `activity_logs`
3. Click **Next**
4. Click **Auto-ID**

5. Add fields:

**Field 1:**
- Field: `nurseId`
- Type: `string`
- Value: `nurse1@rpm.com`
- Click **Add field**

**Field 2:**
- Field: `action`
- Type: `string`
- Value: `viewed_patient_details`
- Click **Add field**

**Field 3:**
- Field: `patientId`
- Type: `string`
- Value: `patient001`
- Click **Add field**

**Field 4:**
- Field: `timestamp`
- Type: `timestamp`
- Value: (select current date/time)

6. Click **Save**

### Verification - All Collections:
You should now see 4 collections in left panel:
- [ ] users
- [ ] patients
- [ ] vitals
- [ ] activity_logs

---

## Step 14: Update Security Rules

### Action:
1. Click **Rules** tab (at top, next to Data)

### What You Should See:
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if
          request.time < timestamp.date(2026, 4, 27);
    }
  }
}
```

### Action:
2. **Delete all existing text**
3. **Copy and paste this EXACTLY:**

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

4. Click **Publish** button

### What You Should See:
- "Your security rules are being published" message
- Then green success notification

### Verification:
- [ ] Rules published successfully
- [ ] No red error messages

---

## Step 15: Get Project ID

### Action:
1. Click **Project Settings** (gear icon in top left, next to "Project Overview")

### What You Should See:
Project settings page with:
- General tab
- Project name
- Project ID
- Project number

### Action:
2. Find **Project ID** field
3. **Copy the value** (looks like: `rpm-nurse-app-xxxxx`)

### Write It Down:
```
My Project ID: _______________________________
```

You'll need this later!

---

## Step 16: Configure Android build.gradle Files

### Terminal Commands:

First, let's check current build.gradle:

```bash
cat android/build.gradle
```

### Expected Output (partial):
```gradle
buildscript {
    ext.kotlin_version = '...'
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath 'com.android.tools.build:gradle:...'
        classpath "org.jetbrains.kotlin:kotlin-gradle-plugin:$kotlin_version"
    }
}
```

---

## Step 17: Update android/build.gradle

### Tell me the output of:
```bash
cat android/build.gradle
```

And I'll tell you exactly what to change.

---

## Step 18: Update android/app/build.gradle

### Tell me the output of:
```bash
cat android/app/build.gradle
```

And I'll tell you exactly what to change.

---

## Step 19: Update android/settings.gradle

### Tell me the output of:
```bash
cat android/settings.gradle
```

And I'll tell you exactly what to change.

---

## Step 20: Test Flutter Build

### Command:
```bash
flutter clean
```

### Expected Output:
```
Cleaning Xcode workspace...
Cleaning Xcode workspace done.
Deleting build...
Deleting .dart_tool...
Deleting Generated.xcconfig...
Deleting flutter_export_environment.sh...
Deleting ephemeral...
```

### Next Command:
```bash
flutter pub get
```

### Expected Output:
```
Running "flutter pub get" in rpmnurseapp...
Resolving dependencies...
Got 78+ dependencies
```

---

## Step 21: Git Commit Phase 2

### Command:
```bash
git add .
```

### Command:
```bash
git status
```

### Expected Output:
```
Changes to be committed:
  new file:   android/app/google-services.json
  modified:   android/build.gradle
  modified:   android/app/build.gradle
  ...
```

### Command:
```bash
git commit -m "PHASE 2: Firebase configuration and setup"
```

### Expected Output:
```
[master xxxxxxx] PHASE 2: Firebase configuration and setup
 X files changed, X insertions(+), X deletions(-)
```

---

## 🎉 PHASE 2 COMPLETE!

### Final Verification Checklist:

**Firebase Console:**
- [ ] Project "RPM Nurse App" created
- [ ] Android app registered
- [ ] Email/Password authentication enabled
- [ ] 4 test users created
- [ ] Firestore database created
- [ ] 4 collections with sample data
- [ ] Security rules published

**Local Project:**
- [ ] google-services.json in android/app/
- [ ] build.gradle files updated
- [ ] flutter clean + pub get successful
- [ ] Git commit made

---

## Test Credentials Reference

| User | Email | Password | Role |
|------|-------|----------|------|
| Nurse 1 | nurse1@rpm.com | nurse123 | nurse |
| Nurse 2 | nurse2@rpm.com | nurse123 | nurse |
| Admin | admin@rpm.com | admin123 | admin |
| Test | testuser@rpm.com | test123 | test |

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Firebase page won't load | Check internet, try different browser |
| Can't create project | Check Google account has permissions |
| google-services.json not downloading | Try different browser, disable ad blockers |
| Package name mismatch | Must be exactly `com.example.rpmnurseapp` |
| Security rules error | Check for typos, copy exactly from guide |
| Build fails | Run `flutter clean` then `flutter pub get` |

---

## When Ready for Phase 3:

Tell me: **"Phase 2 complete, ready for Phase 3"**

---

**Phase 3 Preview:**
- Create login screen UI
- Implement Firebase authentication
- Add role-based routing (nurse vs admin)
- Session management

---

**Last Updated:** March 27, 2026
**Estimated Time:** 2-3 hours
