import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseServices {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  signInWithGoogle() async {
    try {

      final GoogleSignInAccount? googleSignInAccount = await _googleSignIn.signIn();

      if (googleSignInAccount == null) {
        if (kDebugMode) {
          print("Google sign-in was cancelled by the user.");
        }
        return null;
      }

      final GoogleSignInAuthentication googleSignInAuthentication = await googleSignInAccount.authentication;

      final AuthCredential authCredential = GoogleAuthProvider.credential(
        accessToken: googleSignInAuthentication.accessToken,
        idToken: googleSignInAuthentication.idToken,
      );
      await _auth.signInWithCredential(authCredential);

    } on FirebaseAuthException catch (e) {
      if (kDebugMode) {
        print("FirebaseAuthException: ${e.message}");
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        print("An error occurred during Google Sign-In: $e");
      }
      return null;
    }
  }

  // Logout function
  Future<void> signOut() async {
    try {
      // Sign out from Firebase
      await _auth.signOut();

      // Sign out from Google if signed in
      if (await _googleSignIn.isSignedIn()) {
        await _googleSignIn.signOut();
      }

      // Sign out from Facebook
      await FacebookAuth.instance.logOut();

      if (kDebugMode) print("User logged out successfully.");
    } catch (e) {
      if (kDebugMode) print("Error logging out: $e");
    }
  }
}
