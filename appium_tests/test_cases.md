# 🧪 Laza MVP Appium Test Cases

This document outlines the automated end-to-end testing suite for the Laza e-commerce application.

## 🛠️ Tools & Versions
- **Flutter SDK**: 3.24.x (Stable)
- **Appium Server**: 2.x
- **Appium Driver**: UiAutomator2 (Android) / XCUITest (iOS)
- **Python**: 3.10+
- **Appium Python Client**: 4.0.0
- **Selenium**: 4.21.0
- **Android Emulator**: Pixel 6 (API 33) or similar

## 📋 Pre-conditions
1.  **Appium Server**: Start the Appium server on `http://localhost:4723`.
2.  **Environment**: Ensure Python is installed and run `pip install -r requirements.txt`.
3.  **Emulator/Device**: Have an Android Emulator (for `.apk`) or iOS Simulator running.
4.  **App Build**: 
    - Build the debug APK: `flutter build apk --debug`.
    - Update `app_package` and `app_activity` in the scripts if they differ from `com.example.hello_world_app`.

---

## 🔐 Test Case 1: Authentication Flow
**Description**: Validates the full user onboarding journey from signup to login.

- **Objective**: Ensure a new user can successfully create an account and then log in to reach the dashboard.
- **Steps**:
  1.  Open the App.
  2.  Tap the **"Let's Get Started"** button.
  3.  Navigate to the **"Sign Up"** tab.
  4.  Fill in the **Username**, **Email**, and **Password** fields.
  5.  Tap the **"Sign Up"** button.
  6.  Upon redirect, tap the **"Login"** tab.
  7.  Enter the newly created credentials and tap **"Login"**.
- **Expected Results**:
  - The app should navigate to the **Home Screen**.
  - A welcome text (e.g., "Hello") should be visible on the screen.

---

## 🛒 Test Case 2: Cart & Catalog Flow
**Description**: Validates that products can be successfully added to the user's cart.

- **Objective**: Ensure the product catalog is interactive and the cart persists added items.
- **Steps**:
  1.  Launch the app (bypass onboarding if authenticated).
  2.  On the **Home Screen**, tap on the **first product** card in the grid.
  3.  In the **Product Details** screen, tap the **"Add to Cart"** button.
  4.  Navigate to the **Cart Screen** by tapping the shopping bag icon.
- **Expected Results**:
  - The product should appear in the **Cart List**.
  - The cart subtotal should accurately reflect the added item's price.

---

## ⏳ How to Run
1.  Navigate to the `appium_tests/` directory.
2.  Run the Auth test:
    ```bash
    python auth_test.py
    ```
3.  Run the Cart test:
    ```bash
    python cart_test.py
    ```
