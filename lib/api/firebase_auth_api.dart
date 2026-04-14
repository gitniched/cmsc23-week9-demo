import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthApi {
  FirebaseAuth auth = FirebaseAuth.instance;

  Stream<User?> getUser() {
    return auth.authStateChanges();
  }

  Future<String?> signIn(String email, String password) async {
    var credentials;
    try {
      credentials = auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      print(credentials);
    } on FirebaseAuthException catch (e) {
      if (e.code == "invalid-credential") {
        return "Invalid Credential!";
      } else if (e.code == 'invalid-password') {
        return "Wrong Password";
      }
    }
  }

  Future<void> signOut() async {
    try {
      await auth.signOut();
    } on FirebaseAuthException catch (e) {
      print("Code: ${e.code}: ${e.message}");
    }
  }

  Future<String?> signUp(String email, String password) async {
    var credentials;
    try {
      credentials = auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      print(credentials);
    } on FirebaseAuthException catch (e) {
      if (e.code == "invalid-credential") {
        return "Invalid Credential!";
      } else if (e.code == 'invalid-password') {
        return "Wrong Password";
      }
    }
  }
}
