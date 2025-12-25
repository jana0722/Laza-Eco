# Laza E-commerce MVP

A premium Flutter e-commerce application built for the MVP submission. This app features a clean, modular architecture, real-time Firestore integration, and a stunning theme-aware UI (Light/Dark mode).

## 🚀 Project Overview
Laza is a high-performance e-commerce mobile application that leverages the **Platzi Fake Store API** for product management and **Firebase** for backend services. It provides a seamless shopping experience with real-time cart and wishlist synchronization, secure authentication, and a responsive design.

## ⚙️ Installation & Setup

### 1. Prerequisites
- **Flutter SDK**: [Install Flutter](https://docs.flutter.dev/get-started/install) (Version 3.24.x or higher).
- **Dart**: Included with Flutter.
- **Python**: [Install Python 3.10+](https://www.python.org/downloads/) (For Appium tests).

### 2. Project Dependencies
Clone the repository and install the Flutter dependencies:
```bash
flutter pub get
```

### 3. Firebase Setup
Follow the detailed [Firebase Setup Guide](firebase_setup.md) to:
- Configure Authentication (Email/Password).
- Setup Cloud Firestore.
- Add `google-services.json` (Android) and `GoogleService-Info.plist` (iOS).

### 4. Firestore Rules
Deploy the rules provided in [firestore.rules](firestore.rules).
- Go to **Firebase Console** > **Firestore Database** > **Rules**.
- Copy and paste the content of `firestore.rules` and click **Publish**.

---

## 📱 Running the App

### Android Build
- **Run Debug**: `flutter run`
- **Build APK**: `flutter build apk --debug` (Artifact found in `build/app/outputs/flutter-apk/`)

### iOS Build
- **Prerequisites**: macOS with Xcode installed.
- **Setup**: Navigate to `ios/` and run `pod install`.
- **Run Debug**: `flutter run`
- **Build**: `flutter build ios`

---

## 🧪 Appium Testing
Automated E2E tests are located in `/appium_tests`.
1.  Navigate to the folder: `cd appium_tests`
2.  Install requirements: `pip install -r requirements.txt`
3.  Ensure Appium Server is running on `port 4723`.
4.  Run tests:
    - **Auth Flow**: `python auth_test.py`
    - **Cart Flow**: `python cart_test.py`
5.  Read [test_cases.md](appium_tests/test_cases.md) for full details.

---

## 📱 Screenshots
High-quality screenshots of the application (Light & Dark modes) are available in:
- `docs/screenshots/home_screen.png`
- `docs/screenshots/cart_screen_dark.png`
- For more, see the `docs/screenshots/` folder.

---

## 📁 Repository Structure
```text
/lib              # Modular source code
/assets           # Images, Fonts, Brand Assets
/appium_tests     # Automated E2E Scripts
/docs
   /screenshots   # App UI Proofs
   /results       # Appium Logs & Summaries
/apk              # Build outputs
/video            # Feature & Test recordings
README.md         # Main project documentation
firebase_setup.md # Dedicated Firebase guide
firestore.rules   # Security rules
```
