import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final firebase_auth.FirebaseAuth _firebaseAuth =
      firebase_auth.FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  firebase_auth.User? _currentFirebaseUser;

  AuthService() {
    _firebaseAuth.authStateChanges().listen((user) {
      _currentFirebaseUser = user;
      print('Auth state changed: $user');
    });
  }

  Future<User> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      firebase_auth.UserCredential credential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      firebase_auth.User? firebaseUser = credential.user;

      if (firebaseUser == null) {
        throw Exception('Login failed: User is null');
      }

      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(firebaseUser.uid)
          .get();

      if (!userDoc.exists) {
        throw Exception('User document not found in Firestore');
      }

      String role = userDoc['role'] ?? 'nurse';
      String name = userDoc['name'] ?? 'User';

      User user = User(
        uid: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: name,
        role: role,
        isLoggedIn: true,
      );

      print('Login successful: ${user.email} (${user.role})');
      return user;
    } on firebase_auth.FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw Exception('No user found with this email');
      } else if (e.code == 'wrong-password') {
        throw Exception('Incorrect password');
      } else if (e.code == 'invalid-email') {
        throw Exception('Login failed: ${e.message}');
      } else {
        throw Exception('Firebase error: ${e.message}');
      }
    } catch (e) {
      throw Exception('An error occurred: $e');
    }
  }

  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
      _currentFirebaseUser = null;
      print('Logout successful');
    } catch (e) {
      throw Exception('Logout fail+ed: $e');
    }
  }

  firebase_auth.User? getCurrentfirebaseUser() {
    return _firebaseAuth.currentUser;
  }

  bool isLoggedIn() {
    return _firebaseAuth.currentUser != null;
  }

  String getCurrentUserEmail() {
    return _firebaseAuth.currentUser?.email ?? '';
  }

  Future<String> getUserRole() async {
    try {
      firebase_auth.User? currentUser = _firebaseAuth.currentUser;

      if (currentUser == null) {
        throw Exception('No user logged in');
      }

      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .get();

      if (!userDoc.exists) {
        throw Exception('User document not found');
      }

      return userDoc['role'] ?? 'nurse';
    } catch (e) {
      throw Exception('Failed to get user role: $e');
    }
  }

  Future<User> getFullUserData() async {
    try {
      firebase_auth.User? firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        throw Exception('No user logged in');
      }

      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(firebaseUser.uid)
          .get();

      if (!userDoc.exists) {
        throw Exception('User document not found');
      }

      User user = User(
        uid: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: userDoc['name'] ?? 'User',
        role: userDoc['role'] ?? 'nurse',
        isLoggedIn: true,
      );

      return user;
    } catch (e) {
      throw Exception('Failed to get user data: $e');
    }
  }
}
