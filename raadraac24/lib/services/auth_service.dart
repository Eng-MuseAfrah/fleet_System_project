import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<String?> registerUser({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {

    try {

      UserCredential credential =
      await _auth
          .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _firestore
          .collection("users")
          .doc(credential.user!.uid)
          .set({
        "uid": credential.user!.uid,
        "name": name,
        "email": email,
        "role": role,
        "createdAt":
        FieldValue.serverTimestamp(),
      });

      return null;

    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {

    try {

      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return null;

    } catch (e) {
      return e.toString();
    }
  }

  Future<String> getRole() async {

    String uid =
        FirebaseAuth.instance.currentUser!.uid;

    DocumentSnapshot doc =
    await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .get();

    return doc["role"];
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}