# BachelorHome

A new Flutter project.

## Documentation
- **Architecture:** [Read the Architecture Guide](ARCHITECTURE.md)
- **API Docs:** [Postman Collection](docs/flutter_firebase_postman.json) - Version 1.0.0

### Reflection
> **How API documentation improves collaboration:**
> Clear documentation serves as a contract between frontend and backend developers (or future contributors). It reduces ambiguity about data formats, error handling, and authentication, significantly speeding up the onboarding process.
>
> **How versioning helps consistency:**
> Versioning ensures that changes are tracked and that clients (apps) can rely on stable interfaces. It prevents breaking changes from confusing developers and helps in maintaining backward compatibility.

![Architecture Diagram Placeholder](https://via.placeholder.com/800x400?text=Architecture+Diagram+Placeholder)

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Sprint-2 Submission
Flutter & Dart basics implementation for BachelorHome.


## Authentication
Implemented Firebase Authentication using `firebase_auth`.
- **Service:** `lib/services/auth_service.dart`
- **Features:** Sign Up, Login, Sign Out.
- **Pages:** `LoginPage` and `SignupPage` connected to Firebase.

## Responsive Layout Task


### Project Overview
This module demonstrates how to design responsive and adaptive mobile interfaces in Flutter. The application automatically adjusts its layout based on screen size (mobile vs. tablet/desktop) and orientation.

### Implementation Details
We used `MediaQuery` to determine screen width and orientation, and `LayoutBuilder` to switch between a single-column layout for mobile and a multi-column layout for larger screens.

#### Code Snippets

**Using MediaQuery:**
```dart
final size = MediaQuery.of(context).size;
final isTabletOrDesktop = size.width > 600;
```

**Using LayoutBuilder:**
```dart
LayoutBuilder(
  builder: (context, constraints) {
    if (isTabletOrDesktop) {
      return _buildWideLayout();
    } else {
      return _buildNarrowLayout();
    }
  },
)
```

### Screenshots
| Mobile (Portrait) | Tablet/Desktop (Landscape) |
| :---: | :---: |
| ![Mobile Layout](https://via.placeholder.com/300x600?text=Mobile+Layout) | ![Wide Layout](https://via.placeholder.com/600x400?text=Wide+Layout) |

### Reflection
**Challenges:**
- Determining the correct breakpoint logic (differentiating between typical phones and small tablets).
- Ensuring that `Expanded` and `Flexible` widgets don't cause overflow errors when switching layouts.
- Managing state preservation when the layout structure changes completely (though in this stateless example it wasn't an issue).

**Benefits of Responsive Design:**
- **Consistent User Experience:** Users verify functionality regardless of the device they use.
- **Maintainability:** A single codebase serves multiple form factors, reducing the need for separate apps.
- **Future-Proofing:** The app is ready for foldable devices and desktop environments without major refactoring.
