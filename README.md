# 🚀 Task Manager App

A feature-rich, high-performance Flutter application for task management, built with a focus on modern UI/UX and scalable architecture.

## ✨ Features

- **🔐 Secure Authentication**: Full Firebase Authentication integration (Sign Up, Login, Logout) with detailed error handling and form validation.
- **📝 Task Management (CRUD)**: Create, Read, Update, and Delete tasks in real-time using Cloud Firestore.
- **🎯 Task Organization**:
  - **Filtering**: View All, Completed, or Incomplete tasks.
  - **Sorting**: Organize tasks by Newest or Oldest first.
- **💡 Motivational Quotes**: Integrated with the [Quotable API](https://api.quotable.io/random) to provide daily inspiration.
- **🎨 Premium UI/UX**:
  - Custom premium dialogs for destructive actions.
  - Responsive layout with sliver-based scroll effects.
  - Interactive status toggles and form indicators.
- **🏗️ Scalable Architecture**: Built using the **MVVM (Model-View-ViewModel)** pattern with **Provider** for clean state management.

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev)
- **Backend**: [Firebase](https://firebase.google.com) (Auth & Firestore)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **HTTP Client**: [http](https://pub.dev/packages/http)
- **Localization**: [intl](https://pub.dev/packages/intl)

## 📂 Project Structure

```text
lib/
├── models/         # Data models (TaskModel)
├── services/       # API and Firebase services
├── viewmodel/      # Business logic (MVVM)
├── view/           # UI Screens (Home, Login, Signup)
├── widgets/        # Reusable UI components
├── utils/          # Helper utilities and custom dialogs
└── main.dart       # App entry point & Provider setup
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest version recommended)
- A Firebase project

### Setup

1. **Clone the repository**:
   ```bash
   git clone https://github.com/PraJwaL-SDE/sankar-group-assignment.git
   cd task_manager
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Firebase Configuration**:
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/).
   - Add an Android/iOS app to your project.
   - Download the configuration file (`google-services.json` for Android or `GoogleService-Info.plist` for iOS) and place it in the appropriate directory.
   - Enable **Email/Password** Authentication and **Firestore Database**.

4. **Run the app**:
   ```bash
   flutter run
   ```

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---
Built with ❤️ by Antigravity
