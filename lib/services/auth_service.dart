import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  Future<User?> signIn(String email, String password) async {
    try {
      print('DEBUG: Attempting signIn for $email');
      UserCredential result = await _auth
          .signInWithEmailAndPassword(email: email, password: password)
          .timeout(const Duration(seconds: 15));
      print('DEBUG: signIn successful for ${result.user?.uid}');
      return result.user;
    } on FirebaseAuthException catch (e) {
      print('DEBUG: signIn FirebaseAuthException: ${e.code}');
      String message = 'An error occurred';
      if (e.code == 'user-not-found' || e.code == 'invalid-credential') {
        message =
            'User not found or password incorrect. Please sign up if you don\'t have an account.';
      } else if (e.code == 'wrong-password') {
        message = 'Incorrect password. Please try again.';
      } else if (e.code == 'invalid-email') {
        message = 'The email address is not valid.';
      }
      throw Exception(message);
    } catch (e) {
      print('DEBUG: signIn Error: $e');
      throw Exception('Login timed out or service unavailable.');
    }
  }

  Future<User?> signInAnonymously() async {
    try {
      print('DEBUG: Attempting anonymous signIn');
      UserCredential result = await _auth.signInAnonymously();
      print('DEBUG: anonymous signIn successful for ${result.user?.uid}');
      return result.user;
    } catch (e) {
      print('DEBUG: anonymous signIn Error: $e');
      throw Exception(e.toString());
    }
  }

  Future<User?> signUp(String email, String password) async {
    try {
      print('DEBUG: Starting createUserWithEmailAndPassword for $email');
      UserCredential result = await _auth
          .createUserWithEmailAndPassword(email: email, password: password)
          .timeout(const Duration(seconds: 15));

      User? user = result.user;
      print('DEBUG: Auth successful, UID: ${user?.uid}');

      if (user != null) {
        print('DEBUG: Starting Firestore set for users/${user.uid}');
        // Create user doc
        await _firestore
            .collection('users')
            .doc(user.uid)
            .set({'email': email, 'createdAt': FieldValue.serverTimestamp()})
            .timeout(const Duration(seconds: 10));
        print('DEBUG: Firestore set successful');
      }
      return user;
    } on FirebaseAuthException catch (e) {
      print('DEBUG: signUp FirebaseAuthException: ${e.code}');
      String message = 'Sign up failed';
      if (e.code == 'email-already-in-use') {
        message = 'This email is already registered. Try logging in.';
      } else if (e.code == 'weak-password') {
        message = 'The password is too weak. Must be at least 6 characters.';
      } else if (e.code == 'invalid-email') {
        message = 'The email address is not valid.';
      }
      throw Exception(message);
    } catch (e) {
      print('DEBUG: Sign Up Error: $e');
      throw Exception('Sign up timed out. Please check your internet.');
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> resetPassword(String email) async {
    try {
      print('DEBUG: Attempting to send password reset email to $email');
      await _auth.sendPasswordResetEmail(email: email);
      print('DEBUG: Password reset email sent successfully to $email');
    } catch (e) {
      print('DEBUG: Error sending password reset email: $e');
      rethrow;
    }
  }
}
