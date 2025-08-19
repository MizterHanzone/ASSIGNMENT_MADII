import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

Future<UserCredential?> signInWithFacebook() async {
  // Trigger the sign-in flow
  final LoginResult result = await FacebookAuth.instance.login(
      permissions: ['email', 'public_profile']
  );

  if (result.status != LoginStatus.success) {
    // Login failed or was cancelled
    return null;
  }

  // Access the token safely
  final AccessToken? accessToken = result.accessToken;
  if (accessToken == null) return null;

  // Create a credential for Firebase
  final OAuthCredential facebookAuthCredential = FacebookAuthProvider.credential(accessToken.tokenString);

  // Sign in to Firebase
  return await FirebaseAuth.instance.signInWithCredential(facebookAuthCredential);
}
