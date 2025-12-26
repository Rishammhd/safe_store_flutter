import 'package:firebase_auth/firebase_auth.dart';

class Authhelper {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  //SIGNUP
  static Future<void> createaccount(String email, String password) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.toLowerCase().trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        throw 'Email already in use';
      }
      throw e.message ?? 'Signup failed';
    }
  }

  //LOGIN
  static Future<String> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return "login succeful";
    } on FirebaseAuthException catch (e) {
      return e.message ?? "authentication error";
    } catch (e) {
      return e.toString();
    }
  }

  //logout

  static Future logout() async {
    try {
      await _auth.signOut();
    } on FirebaseAuthException catch (e) {
      return e.message ?? "error signing out";
    }
  }

  // //USER LOOGED IN
  // static Future<bool> userloggedin() async {
  //  return  _auth.currentUser != null;
  // }
  static String? get uid => _auth.currentUser?.uid;
}
