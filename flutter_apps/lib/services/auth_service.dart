import 'package:firebase_auth/firebase_auth.dart';
import '../core/models/app_user.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Mock User for fallback
  final AppUser _mockUser = AppUser(
    uid: 'mock-user-123',
    email: 'mock@bachelorhome.com',
    displayName: 'Mock User',
  );

  AppUser? _userFromFirebaseUser(User? user) {
    return user != null
        ? AppUser(uid: user.uid, email: user.email, displayName: user.displayName)
        : null;
  }

  // Sign Up
  Future<AppUser?> signUp(String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return _userFromFirebaseUser(credential.user);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'configuration-not-found' || e.code == 'auth/configuration-not-found') {
        print('Firebase Auth Error: ${e.code} - Email/Password Auth is disabled. FALLING BACK TO MOCK AUTH.');
        return _mockUser; // Fallback to mock user
      } else {
        print('Firebase Auth Error: ${e.code} - ${e.message}');
      }
      return null;
    } catch (e) {
      print('General Error: $e');
      return null;
    }
  }

  // Sign In
  Future<AppUser?> signIn(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return _userFromFirebaseUser(credential.user);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'configuration-not-found' || e.code == 'auth/configuration-not-found') {
        print('Firebase Auth Error: ${e.code} - Email/Password Auth is disabled. FALLING BACK TO MOCK AUTH.');
        return _mockUser; // Fallback to mock user
      } else {
        print('Firebase Auth Error: ${e.code} - ${e.message}');
      }
      return null;
    } catch (e) {
      print('General Error: $e');
      return null;
    }
  }

  // Sign Out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Get Current User
  AppUser? get currentUser => _userFromFirebaseUser(_auth.currentUser);

  // Auth State Changes Stream
  Stream<AppUser?> get authStateChanges {
    return _auth.authStateChanges().map(_userFromFirebaseUser);
  }
}
