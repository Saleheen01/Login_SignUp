# 🔐 Flutter Login & Signup App

A Flutter-based Login and Signup application integrated with **Firebase Authentication**.

This project was built to learn how to build an authentication system in Flutter and connect it with Firebase using the FlutterFire CLI.

---

## 📱 Project Overview

This application provides a complete authentication flow using **Email/Password authentication**.

Users can:

- Create a new account
- Log in with an existing account
- Reset their password
- Log out
- Automatically remain logged in after restarting the application
- Receive Firebase authentication error messages

The application uses Firebase's authentication state listener to automatically determine whether the user should see the Login page or the Home page.

---

## ✨ Features

- 🔐 User Login
- 📝 User Signup
- 📧 Email validation
- 🔑 Password validation
- 👁️ Show/Hide password
- 🔄 Confirm password validation
- 🔁 Forgot password
- 🚪 Logout
- 🔥 Firebase Authentication
- 🔄 Persistent authentication state
- ⚡ Automatic authentication state handling
- 📱 Android support
- 🌐 Web support
- ❌ Firebase error handling
- ⏳ Loading indicators during authentication

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Application framework |
| Dart | Programming language |
| Firebase Core | Firebase initialization |
| Firebase Authentication | User authentication |
| FlutterFire CLI | Connecting Flutter with Firebase |
| Firebase CLI | Managing Firebase from terminal |
| Android Studio | Development environment |
| Git | Version control |
| GitHub | Code hosting |

---

# 📂 Project Structure

```text
Login_SignUp/
│
├── android/
├── ios/
├── web/
├── lib/
│   │
│   ├── main.dart
│   ├── login_page.dart
│   ├── signup_page.dart
│   ├── auth_service.dart
│   └── firebase_options.dart
│
├── test/
├── pubspec.yaml
├── pubspec.lock
├── README.md
└── ...