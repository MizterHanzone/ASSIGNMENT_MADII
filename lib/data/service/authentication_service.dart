import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class Authenticate {
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String> register({
    required String email,
    required String password,
    required String name,
    required String phoneNumber,
  }) async {
    String response = "Something went wrong";

    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _fireStore.collection("users").doc(credential.user!.uid).set({
        'uid': credential.user!.uid,
        'name': name,
        'email': email,
        'phoneNumber': phoneNumber,
      });

      response = "success"; // Return success
    } on FirebaseAuthException catch (e) {
      response = e.message ?? "FirebaseAuthException occurred";
      if (kDebugMode) {
        print("FirebaseAuthException: ${e.code} - ${e.message}");
      }
    } catch (e) {
      response = e.toString();
      if (kDebugMode) {
        print("Error: $e");
      }
    }

    return response;
  }

  Future<String> login({
    required String email,
    required String password,
  }) async {
    String response = "Something went wrong";
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      response = "Login successful! UID: ${credential.user!.uid}";
    } on FirebaseAuthException catch (e) {
      if (kDebugMode) {
        print("FirebaseAuthException: ${e.code} - ${e.message}");
      }
      response = e.message ?? "Login failed";
    } catch (e) {
      if (kDebugMode) {
        print("Error: ${e.toString()}");
      }
      response = e.toString();
    }
    return response;
  }

}
