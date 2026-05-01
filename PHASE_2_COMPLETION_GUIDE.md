# PHASE 2 - Firebase Configuration
## Complete Step-by-Step Execution Guide

**Current Status:** Phase 1 Complete - Flutter project setup done
**Duration:** 1 Day
**Estimated Hours:** 3-4 hours
**Next Step:** Create Firebase Project

---

## Overview

In this phase we will:
1. Create a Firebase Project in Firebase Console
2. Configure Android app in Firebase
3. Add iOS app (optional, for later)
4. Set up Firestore database
5. Configure Authentication
6. Set up Security Rules

---

## Step 1: Create Firebase Project

### What You Need:
- Google Account (Gmail)
- Web Browser (Chrome, Firefox, etc.)

### Instructions:

1. Go to: **https://console.firebase.google.com/**
2. Click **"Add project"** (large blue button)
3. In the dialog that appears, type: `RPM Nurse App`
4. Click **Continue**
5. You'll see "Enable Google Analytics?" - Toggle it **OFF** (we don't need it for now)
6. Click **Create Project**
7. Wait 2-3 minutes for the project to be created

### Expected Result:
You should see a Firebase dashboard with your project name at the top

### What to Tell Me:
"Firebase project created successfully" or any errors you see

---

## Step 2: Register Android App in Firebase

### Instructions:

1. In Firebase Console, click the **Android icon** (or look for "Add app")
2. You'll see a form asking for:
   - **Android package name:** `com.rpm.nurseapp`
   - Leave other fields as default
3. Click **Register app**
4. You'll see: **"Download google-services.json"**
5. Click the button to **Download google-services.json**
6. A file will download to your Downloads folder

### Next Step - Copy the File to Your Project:

7. **Open File Explorer** and navigate to: `Downloads` folder
8. Find **google-services.json**
9. **Copy** the file
10. Navigate to your project: `C:\Users\pc\Desktop\Education\Fourth Year\FYP\RPM\RPM_APP\rpmnurseapp\android\app\`
11. **Paste** google-services.json in the `app` folder

### Verification Command:

In terminal, type:
```bash
ls -la android/app/google-services.json
```

### Expected Output:
```
-rw-r--r-- 1 pc None 2345 Mar 27 16:00 android/app/google-services.json
```

### What to Tell Me:
The output of the above command or "File pasted successfully"

---

## Step 3: Continue Firebase Console Setup

### Back in Firebase Console:

1. Click **Next** (after registering the Android app)
2. You'll see instructions to add dependencies - **We already did this in Phase 1**, so click **Next**
3. Click **Next** again (for SDK configuration)
4. Finally, click **Continue to console**

### Expected Result:
You're back at the Firebase project dashboard

---

## Step 4: Enable Email/Password Authentication

### In Firebase Console:

1. On the left sidebar, find **Authentication** (under "Build")
2. Click **Authentication**
3. Click the **Sign-in method** tab
4. Look for **Email/Password**
5. Click on it
6. Toggle **Enable** (the switch at the top right)
7. Click **Save**

### Verification:
You should see "Email/Password" with a green checkmark showing "Enabled"

### What to Tell Me:
"Email/Password authentication enabled" or show me that you see the green checkmark

---

## Step 5: Create Test Users in Firebase

### Still in Authentication Section:

1. Click the **Users** tab
2. Click **Add user** button
3. Fill in:
   - **Email:** `nurse1@rpm.com`
   - **Password:** `nurse123`
4. Click **Add user**

### Repeat for More Test Users:

Repeat Step 3 three more times with:

**User 2:**
- Email: `nurse2@rpm.com`
- Password: `nurse123`

**User 3:**
- Email: `admin@rpm.com`
- Password: `admin123`

**User 4:**
- Email: `testuser@rpm.com`
- Password: `test123`

### Expected Result:
You should see 4 users listed in the Users tab

### What to Tell Me:
Number of users showing in the list (should be 4)

---

## Step 6: Create Firestore Database

### In Firebase Console:

1. On the left sidebar, find **Firestore Database** (under "Build")
2. Click **Firestore Database**
3. Click **Create database** button
4. A dialog will appear asking about location and security rules
5. For **Location**, select the closest to you (e.g., `us-east1` or your region)
6. For **Security rules**, click **Start in test mode**
7. Click **Create**

### Wait:
The database will initialize (1-2 minutes)

### Expected Result:
You'll see an empty Firestore database with a message "Start with a collection"

### What to Tell Me:
"Firestore database created successfully"

---

## Step 7: Create Database Collections

We'll create the database structure. In Firestore Console:

### Create Collection 1: "users"

1. Click **Start collection**
2. Type collection name: `users`
3. Click **Next**
4. You'll see "Add first document"
5. Leave it as is, click **Auto-ID**
6. You'll see a form to add fields:
   - **Field name:** `email` | **Type:** String | **Value:** `nurse1@rpm.com`
   - Click **Add field**
   - **Field name:** `role` | **Type:** String | **Value:** `nurse`
   - Click **Add field**
   - **Field name:** `name` | **Type:** String | **Value:** `Sarah Johnson`
7. Click **Save**

### Create Collection 2: "patients"

1. On the left sidebar, click **Start collection** again
2. Type: `patients`
3. Click **Next**
4. Click **Auto-ID**
5. Add fields:
   - **Field name:** `name` | **Type:** String | **Value:** `John Doe`
   - Click **Add field**
   - **Field name:** `age` | **Type:** Number | **Value:** `65`
   - Click **Add field**
   - **Field name:** `gender` | **Type:** String | **Value:** `Male`
   - Click **Add field**
   - **Field name:** `medicalCondition` | **Type:** String | **Value:** `Post-operative monitoring`
   - Click **Add field**
   - **Field name:** `assignedNurse` | **Type:** String | **Value:** `nurse1@rpm.com`
6. Click **Save**

### Create Collection 3: "vitals"

1. Click **Start collection** again
2. Type: `vitals`
3. Click **Next**
4. Click **Auto-ID**
5. Add fields:
   - **Field name:** `patientId` | **Type:** String | **Value:** `patient001`
   - Click **Add field**
   - **Field name:** `heartRate` | **Type:** Number | **Value:** `78`
   - Click **Add field**
   - **Field name:** `breathingRate` | **Type:** Number | **Value:** `16`
   - Click **Add field**
   - **Field name:** `temperature` | **Type:** Number | **Value:** `37.2`
   - Click **Add field**
   - **Field name:** `timestamp` | **Type:** Timestamp | **Value:** (current time)
6. Click **Save**

### Create Collection 4: "activity_logs"

1. Click **Start collection** again
2. Type: `activity_logs`
3. Click **Next**
4. Click **Auto-ID**
5. Add fields:
   - **Field name:** `nurseId` | **Type:** String | **Value:** `nurse1@rpm.com`
   - Click **Add field**
   - **Field name:** `action` | **Type:** String | **Value:** `viewed_patient_details`
   - Click **Add field**
   - **Field name:** `patientId` | **Type:** String | **Value:** `patient001`
   - Click **Add field**
   - **Field name:** `timestamp` | **Type:** Timestamp | **Value:** (current time)
6. Click **Save**

### Verification:
On the left sidebar of Firestore, you should see 4 collections:
- [ ] users
- [ ] patients
- [ ] vitals
- [ ] activity_logs

### What to Tell Me:
"All 4 collections created" or list what you see

---

## Step 8: Configure Firestore Security Rules

### In Firebase Console - Firestore:

1. Click the **Rules** tab (next to Data)
2. You'll see the default test mode rules
3. Replace ALL the text with this:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow authenticated users to read their own data
    match /{document=**} {
      allow read, write: if request.auth != null;
    }

    // Users collection - specific rules
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }

    // Patients collection - nurses can read assigned patients
    match /patients/{patientId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
    }

    // Vitals collection - readable by all authenticated users
    match /vitals/{vitalId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
    }

    // Activity logs - readable by all authenticated users
    match /activity_logs/{logId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
    }
  }
}
```

4. Click **Publish** button
5. Confirm the popup warning

### Expected Result:
Green message: "Rules updated successfully"

### What to Tell Me:
"Security rules published successfully"

---

## Step 9: Get Your Firebase Config in Flutter

### In Firebase Console:

1. Click **Project Settings** (gear icon) at top left
2. Go to **Your apps** section
3. Find your Android app entry
4. You should see some config values
5. Copy the **Project ID** (you'll see it displayed)

### What to Tell Me:
The Project ID (looks like: `rpm-nurse-app-xxxxx`)

---

## Step 10: Test Firebase Connection in Flutter

Go back to your terminal and run:

```bash
flutter pub get
```

(This ensures all Firebase packages are properly synced)

### Expected Output:
```
Running "flutter pub get" in rpmnurseapp...
... (packages already installed message)
```

---

## Step 11: Update main.dart for Firebase Initialization

### Open the file:
```bash
cat lib/main.dart
```

This shows you the current main.dart content. Tell me what you see.

---

## Step 12: Update Project Git

### Stage all changes:
```bash
git add .
```

### Verify:
```bash
git status
```

### Expected Output:
You should see:
- android/app/google-services.json (new file)
- Possibly other Firebase-related changes

### Commit:
```bash
git commit -m "PHASE 2: Firebase project setup and configuration"
```

### Expected Output:
```
[master xxxxx] PHASE 2: Firebase project setup and configuration
 X files changed, X insertions(+)
 create mode 100644 android/app/google-services.json
```

### What to Tell Me:
The commit message you see confirming the commit

---

## Step 13: Verification Checklist

Before moving to Phase 3, verify:

- [ ] Firebase project created at console.firebase.google.com
- [ ] Android app registered with package name `com.rpm.nurseapp`
- [ ] google-services.json downloaded and placed in `android/app/`
- [ ] Email/Password authentication enabled
- [ ] 4 test users created (nurse1, nurse2, admin, testuser)
- [ ] Firestore database created
- [ ] 4 collections created (users, patients, vitals, activity_logs)
- [ ] Sample data added to each collection
- [ ] Security rules published
- [ ] Git commit made

---

## 🎉 PHASE 2 COMPLETE!

### Final Status:
```
✅ Firebase project created
✅ Android app registered
✅ google-services.json configured
✅ Authentication enabled
✅ Test users created
✅ Firestore database created
✅ Collections and sample data added
✅ Security rules published
✅ Committed to Git
✅ Ready for Phase 3
```

### Next Phase:
**Phase 3 will focus on:**
- Creating authentication screens
- Implementing Firebase login
- Role-based routing

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Firebase project won't create | Check Google account permissions, try browser refresh |
| google-services.json download fails | Download again, check Downloads folder |
| Firestore database won't initialize | Try different region, check if Firebase is free tier eligible |
| Can't create collections | Make sure Firestore is in test mode |
| Security rules won't publish | Check for typos, copy from this guide exactly |

---

## Important Notes

⚠️ **Security Reminder:**
- `google-services.json` is already in `.gitignore` so it won't be committed to Git (good!)
- Your test credentials are for development only
- We'll change security rules to be stricter in production

📝 **Keep this information:**
- Project ID: _____________ (fill in when you know it)
- Test User (Nurse): nurse1@rpm.com / nurse123
- Test User (Admin): admin@rpm.com / admin123

---

**Last Updated:** March 27, 2026
**Phase Status:** Ready to Execute
**Estimated Time:** 2-3 hours

---

## When You're Ready for Phase 3:

**Tell me:** "Phase 2 complete, ready for Phase 3"

I'll guide you through creating the authentication screens and connecting Firebase login.
