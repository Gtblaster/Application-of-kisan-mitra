# Blueprint: Kisanmitra Flutter Application

This document outlines the architecture, features, and implementation plan for the Kisanmitra application.

## 1. Project Overview

Kisanmitra is a production-ready, scalable Flutter application for farmers. It leverages a Firebase backend for core functionalities, provides multi-language support, incorporates an offline-first design, and features an AI-powered crop disease detection workflow. The app is built with a focus on clean architecture, modular code, and long-term sustainability.

## 2. Core Features

### Firebase Integration
- **Authentication**: `firebase_auth` for Email/Password, Google, and Phone Number login.
- **Database**: `cloud_firestore` for user profiles, crop scanning history, and a knowledge base for crop diseases and treatments.
- **Storage**: `firebase_storage` for uploading and storing images of crops for analysis.
- **Push Notifications**: `firebase_messaging` to send alerts and updates to farmers.
- **Analytics & Crash Reporting**: `firebase_analytics` and `firebase_crashlytics` for monitoring and stability.
- **App Check**: `firebase_app_check` to protect backend resources from abuse.

### AI-Powered Disease Detection
- **Image Analysis**: Users can capture or upload a photo of a crop.
- **Backend Processing**: The image is sent to a generative AI backend (using Firebase AI and Google's Gemini models) for disease identification.
- **Solution Retrieval**: Based on the AI's diagnosis, the app fetches detailed treatment information from the Firestore database.

### User Interface & Experience
- **Multi-language Support**: Full internationalization for English, Hindi, and Marathi using `easy_localization`.
- **Theming**: A consistent and modern UI with support for both light and dark modes. Theming is centralized for easy updates.
- **Offline-First**: Critical data (like recent scans) is cached locally using `hive`, allowing the app to be functional without an internet connection. Data syncs automatically when the connection is restored.
- **Responsive Design**: The UI is designed to work seamlessly on various screen sizes.

### Application Screens
- **Login**: A comprehensive authentication screen with multiple sign-in options.
- **Home Dashboard**: The main landing screen showing key information like weather and a map view.
- **Scan**: The interface for capturing/uploading crop images.
- **Treatment**: Displays the results of the AI diagnosis and recommended treatments.
- **History**: A list of the user's past scans and results.
- **Settings**: For profile management, language selection, and logging out.

## 3. Architecture & Technology Stack

- **Architecture**: Clean Architecture, separating the application into three distinct layers:
    - **Presentation**: UI (Widgets), State Management (Provider).
    - **Domain**: Business Logic (Use Cases, Entities).
    - **Data**: Data Sources (Firebase, Local Cache, APIs), Repositories.
- **State Management**: `provider` for dependency injection and managing UI state.
- **Routing**: `go_router` for a declarative and robust navigation system.
- **Local Storage**: `hive` for fast and efficient offline caching.
- **AI**: `firebase_ai` to interact with Gemini models for image analysis.
- **Theming**: `google_fonts` for rich typography.
- **Image Picking**: `image_picker` for selecting images from the gallery or camera.

## 4. Implementation Plan

### Phase 1: Foundation & Authentication (Completed)
- **Action**: Set up the initial project structure, folders, and essential dependencies in `pubspec.yaml`.
- **Action**: Create the `blueprint.md` documentation.
- **Action**: Add translation files (`en.json`, `hi.json`, `mr.json`) and configure `easy_localization`.
- **Action**: Implement the core `main.dart` with Firebase initialization, Provider setup, and theme configuration.
- **Action**: Build the complete authentication flow (Login screen, data/domain/presentation layers).

### Phase 2: Core UI & Home Screen (In Progress)
- **Action**: Develop the main navigation shell (e.g., `BottomNavigationBar`).
- **Action**: Build the Home Dashboard UI with placeholder widgets for weather and maps.
- **Action**: Create the Settings screen UI for language switching and profile display.

### Phase 3: AI-Powered Scanning (Completed)
- **Action**: Implement the Scan screen UI with `image_picker` to capture and upload images.
- **Action**: Integrate `firebase_storage` for image uploads.
- **Action**: Integrate `firebase_ai` to send the image to the Gemini model and parse the response.
- **Action**: Build the Treatment screen to display results.

### Phase 4: Offline-First & History
- **Action**: Integrate `hive` for local data caching.
- **Action**: Implement the logic to save recent scans to the local database.
- **Action**: Build the History screen to display cached and synced scans.
- **Action**: Create a sync service to upload offline data to Firebase.

### Phase 5: Polish & Finalization
- **Action**: Implement push notifications with `firebase_messaging`.
- **Action**: Secure the database with Firestore rules.
- **Action**: Write unit and widget tests for critical components.
- **Action**: Finalize UI/UX, add animations, and conduct thorough testing.

## 5. Scan Page Implementation Details

- **Image Picking**: The `ScanPage` uses the `image_picker` package to allow users to select an image from their gallery or take a new picture with the camera.
- **State Management**: The `_ScanPageState` manages the selected image file, the analysis result, and the loading state.
- **AI Analysis**: The `_analyzeImage` method sends the selected image to the Gemini 1.5 Flash model using the `firebase_ai` package. The prompt asks the model to identify the crop disease and suggest a remedy.
- **UI**: The UI displays the selected image, buttons for taking a picture or uploading an image, and an "Analyze Image" button. The analysis result is displayed in a `Text` widget below the buttons.
- **Permissions**: The app requests the necessary permissions for camera and gallery access on both Android and iOS.
