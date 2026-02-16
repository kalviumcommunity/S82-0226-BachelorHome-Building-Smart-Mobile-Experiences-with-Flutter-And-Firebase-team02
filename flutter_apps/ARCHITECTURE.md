# Architecture & Integration Guide

**Project:** BachelorHome  
**Version:** 1.0.0  
**Updated:** 2026-02-16

---

## 1. System Overview

**BachelorHome** is a Flutter-based mobile application designed to connect bachelors with rental property owners. The app uses Firebase as its backend-as-a-service (BaaS) to handle authentication, data storage, and file management.

### Tech Stack
- **Frontend Framework:** Flutter (Dart)
- **State Management:** Provider / Riverpod (To be confirmed in code)
- **Routing:** GoRouter
- **Backend:** Firebase
    - **Authentication:** Email/Password, Google Sign-In
    - **Database:** Cloud Firestore (NoSQL)
    - **Storage:** Firebase Cloud Storage (Images/Docs)
    - **Hosting:** Firebase Hosting (for Web)

---

## 2. Directory Structure

The project follows a **Feature-First** architecture, ensuring scalability and maintainability.

```
lib/
 ┣ 📂 core/             # Core functionality shared across features
 ┃ ┣ 📂 theme/          # App themes, colors, and styles
 ┃ ┗ 📂 utils/          # Helper functions and constants
 ┣ 📂 features/         # Feature-based modules
 ┃ ┣ 📂 auth/           # Authentication feature (Login, Signup)
 ┃ ┃ ┣ 📂 data/         # Repositories and data sources
 ┃ ┃ ┗ 📂 presentation/ # Widgets and pages
 ┃ ┣ 📂 bachelor/       # Bachelor-specific features (Home, Search)
 ┃ ┣ 📂 owner/          # Owner-specific features (Dashboard, Post Property)
 ┃ ┗ 📂 splash/         # Splash screen and initialization
 ┗ 📄 main.dart         # App entry point and routing configuration
```

---

## 3. Data Flow

The application follows a unidirectional data flow pattern.

```mermaid
graph TD
    User[User Interaction] --> View[Flutter UI (Screens/Widgets)]
    View --> Logic[Business Logic (Providers/Controllers)]
    Logic --> Repo[Repository Layer]
    Repo --> Firebase[Firebase Services]
    
    Firebase --Stream/Future--> Repo
    Repo --Model--> Logic
    Logic --State--> View
    View --Rebuild--> User
```

1. **User Action:** User taps a button (e.g., "Login").
2. **Logic Layer:** The controller calls the repository to perform the action.
3. **Repository:** Communicates with Firebase Auth or Firestore.
4. **Firebase:** Returns data or success/failure status.
5. **State Update:** The UI updates based on the new state (e.g., Navigate to Home).

---

## 4. Firebase Integration

### Authentication
- **Method:** Firebase Auth
- **Flow:**
    1. User enters credentials.
    2. App sends credentials to Firebase Auth.
    3. On success, Firebase returns a User Credential and ID Token.
    4. App stores the user session and navigates to the appropriate home screen based on user role (Bachelor/Owner).

### Database (Firestore)
- **Structure:**
    - `users/{userId}`: Stores user profile data and roles.
    - `properties/{propertyId}`: Stores rental property details.
    - `bookings/{bookingId}`: Stores booking requests.
- **Security:**
    - Firestore Security Rules must be configured to allow only authenticated users to read/write their own data.

### Storage
- Used for storing user profile pictures and property images.
- Images are compressed before upload to save bandwidth.

---

## 5. Deployment & Maintenance

### Deployment
1. **Android:**
   ```bash
   flutter build apk --release
   ```
2. **iOS:**
   ```bash
   flutter build ipa --release
   ```
3. **Web:**
   ```bash
   flutter build web
   firebase deploy
   ```

### Configuration
- **Environment Variables:** stored in `.env` (if applicable) or `dart-defines`.
- **Firebase Config:** Managed via `flutterfire configure`.

### Documentation Update Checklist
- [ ] Update API docs if new Firebase endpoints are added.
- [ ] Update `ARCHITECTURE.md` if directory structure changes.
- [ ] Review Security Rules when adding new collections.

---

## 6. Accessing API Documentation

The API interaction is documented using Postman.

- **File:** `docs/flutter_firebase_postman.json`
- **Import:** Import this file into Postman to see the request structure.
- **Variables:** Update `API_KEY`, `PROJECT_ID` in Postman Environment variables to test real endpoints.
