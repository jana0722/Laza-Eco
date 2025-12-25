# 🔥 Firebase Setup Guide

Follow these steps to configure the backend for the Laza E-commerce App.

## 1. Create Firebase Project
1.  Go to the [Firebase Console](https://console.firebase.google.com/).
2.  Click **"Add Project"** and name it `Laza-MVP`.
3.  Click **Continue** (Google Analytics is optional).

## 2. Authentication Setup
1.  In the left sidebar, click **Build** > **Authentication**.
2.  Click **Get Started**.
3.  Choose **Email/Password** as the Sign-in provider.
4.  Enable it and click **Save**.

## 3. Firestore Database Setup
1.  Click **Build** > **Firestore Database**.
2.  Click **Create Database**.
3.  Choose a location and start in **Production mode** (or Test mode).
4.  **Security Rules**:
    - Go to the **Rules** tab.
    - Important: Copy the rules from the [firestore.rules](firestore.rules) file in the project.
    - Paste them into the editor and click **Publish**.

## 4. Platform Configuration

### 🤖 Android
1.  Click the Android icon in Project Overview.
2.  **Package Name**: `com.example.hello_world_app` (Verify in `android/app/src/main/AndroidManifest.xml`).
3.  Register app and download `google-services.json`.
4.  Place it in: `/android/app/google-services.json`.

### 🍎 iOS
1.  Click **Add App** > iOS icon.
2.  **Bundle ID**: `com.example.helloWorldApp` (Verify in Xcode project settings).
3.  Register app and download `GoogleService-Info.plist`.
4.  Place it in: `/ios/Runner/GoogleService-Info.plist`.

## 5. Deployment Verified
The app is configured to handle:
- **`users`** collection: Stores addresses and payment cards.
- **`carts`** collection: Managed via `{userId}/items/{productId}`.
- **`favorites`** collection: Managed via `{userId}/items/{productId}`.
