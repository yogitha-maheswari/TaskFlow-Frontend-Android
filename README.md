# TaskFlow – Flutter Frontend - Android App

TaskFlow is a modern **task management mobile application** built using **Flutter**, designed to help users organize tasks efficiently with a clean, intuitive, and responsive UI.

This repository contains the **Android frontend** of the TaskFlow application, featuring **Firebase Cloud Messaging (FCM)** for real-time notifications.

---

## 🚀 Features

- 🔐 Secure authentication (Login / Register / Reset Password)
- 📂 Task categories and task management
- ⏰ Deadline & priority handling
- 🔔 Push notifications using Firebase Cloud Messaging (FCM)
- 📱 Native Android support
- 🌐 Connected to a cloud-hosted backend (Render + MongoDB Atlas)

---

## 🛠 Tech Stack

- **Flutter** (Dart)
- **Provider** (State Management)
- **HTTP** (API communication)
- **Flutter Secure Storage** (Token storage)
- **Firebase Cloud Messaging (FCM)**
- **Android SDK**

---

## 🔗 Backend API

The Android app communicates with the TaskFlow backend hosted on Render:

🔗 **Live API**  
https://taskflow-backend-g86v.onrender.com/

---

## 📁 Backend Repository

🔗 https://github.com/yogitha-maheswari/TaskFlow-Backend

---

## 📦 Android App

### ▶ Download & Install (APK)

1. Go to the **Releases** section of this repository  
2. Download the latest **`app-release.apk`**  
3. Open the APK on your Android device  
4. Allow installation from unknown sources (if prompted)  
5. Launch **TaskFlow**

---

## 🔔 Push Notifications

- Task reminders and updates are delivered using **Firebase Cloud Messaging (FCM)**
- Notifications work even when the app is in the background or closed
- Requires internet connection and notification permissions enabled

---

## 🧪 Local Development

### 🔧 Prerequisites

- Flutter SDK
- Android Studio
- Android Emulator or Physical Device
- Git

### ▶ Run Locally

```bash
flutter pub get
flutter run
```
