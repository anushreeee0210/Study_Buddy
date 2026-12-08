
# 📚 StudyBuddy – Student Productivity App

StudyBuddy is a Flutter-based student productivity application designed to help students organize their academic activities, manage study tasks, access notes, and track their learning progress through a simple and user-friendly interface.

Built using Flutter and Firebase, the application provides different modules to make students' daily study activities more organized and manageable.

## ✨ Features

- **User Authentication:** Login and Sign-up screens.
- **Password Recovery:** Forgot password, OTP verification, and reset password screens.
- **Home Dashboard:** Centralized dashboard for accessing study-related sections.
- **Task Management:** Dedicated section for viewing and organizing study tasks.
- **Notes Management:** Access study notes through a dedicated notes section.
- **Progress Tracking:** Visualize study progress and performance statistics.
- **Student Profile:** Manage personal profile and application settings.
- **Firebase Integration:** Firebase Authentication and Cloud Firestore integration.
- **Reusable UI Components:** Custom buttons, text fields, password fields, and form validation.
- **Custom Theme:** Centralized colors, typography, spacing, and styling.

## 🛠️ Tech Stack

| Category | Technologies |
|---|---|
| Language | Dart |
| Framework | Flutter |
| Backend Services | Firebase |
| Authentication | Firebase Authentication |
| Database | Cloud Firestore |
| UI | Material Design |
| IDE | Android Studio, VS Code |
| Version Control | Git, GitHub |

## 📱 Application Modules

### 1. Authentication Module
- Welcome Screen
- Sign Up
- Login
- Forgot Password
- OTP Verification
- Reset Password
- Success Screen

### 2. Home Dashboard
- Main dashboard
- Study-related overview
- Navigation between application modules

### 3. Tasks Module
- Study task interface
- Task organization
- Task status and priority display

### 4. Notes Module
- Dedicated notes screen
- Study material organization
- Notes interface

### 5. Progress Module
- Study progress overview
- Weekly progress statistics
- Performance visualization

### 6. Profile Module
- Student profile
- Profile information
- Settings and preferences

## 📂 Project Structure

```text
Study_Buddy/
│
├── android/
│
├── lib/
│   ├── core/
│   │   ├── theme/
│   │   │   ├── app_colors.dart
│   │   │   ├── app_radius.dart
│   │   │   ├── app_spacing.dart
│   │   │   ├── app_text_styles.dart
│   │   │   └── app_theme.dart
│   │   │
│   │   ├── validation/
│   │   │   └── form_validators.dart
│   │   │
│   │   └── widgets/
│   │       ├── app_button.dart
│   │       ├── app_text_field.dart
│   │       └── password_field.dart
│   │
│   ├── routes/
│   │   └── app_routes.dart
│   │
│   ├── screens/
│   │   ├── auth/
│   │   ├── home_screen.dart
│   │   ├── main_screen.dart
│   │   ├── tasks_screen.dart
│   │   ├── notes_screen.dart
│   │   ├── progress_screen.dart
│   │   ├── me_screen.dart
│   │   └── add_data_firestore.dart
│   │
│   ├── firebase_options.dart
│   └── main.dart
│
├── test/
├── web/
├── windows/
├── firebase.json
├── pubspec.yaml
└── README.md
```

## ⚙️ Installation and Setup

### Prerequisites

Make sure you have installed:

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Git
- Firebase Account

### Step 1: Clone the Repository

```bash
git clone https://github.com/your-username/Study_Buddy.git
```

### Step 2: Navigate to the Project Directory

```bash
cd Study_Buddy
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

### Step 4: Configure Firebase

1. Create a project in the [Firebase Console](https://console.firebase.google.com/).
2. Register your Android application.
3. Configure Firebase for your Flutter project.
4. Enable Firebase Authentication.
5. Set up Cloud Firestore.
6. Verify your Firebase configuration.

### Step 5: Run the Application

```bash
flutter run
```

## 🔥 Firebase Integration

StudyBuddy uses Firebase services for backend functionality:

- **Firebase Authentication:** Handles user authentication.
- **Cloud Firestore:** Provides cloud database functionality for storing application data.

## 🚀 Future Improvements

- Implement complete task creation, editing, and deletion.
- Add dynamic notes management.
- Integrate a study timer and reminders.
- Improve real-time progress tracking.
- Add push notifications.
- Introduce personalized study recommendations.
- Enhance profile management.

## 👩‍💻 Developer

**Anushree Pandey**

Flutter Developer | Mobile Application Development

## ⭐ Support

If you find this project interesting, consider giving the repository a star!

---

**Built with Flutter & Firebase ❤️**
