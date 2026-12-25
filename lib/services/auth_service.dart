
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<UserCredential> signup(
      String email, String password) {
    return auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> login(
      String email, String password) {
    return auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Initialize Google Sign-In
      await GoogleSignIn.instance.initialize(
        serverClientId: '981789116731-ac5rtpd7qoegpms2hf9n2q31pfh9695c.apps.googleusercontent.com',
      );

      // Open Google account selection
      final GoogleSignInAccount googleUser =
      await GoogleSignIn.instance.authenticate();

      // Get authentication details
      final GoogleSignInAuthentication googleAuth =
          googleUser.authentication;

      // Create Firebase credential
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Sign in with Firebase
      return await FirebaseAuth.instance.signInWithCredential(credential);

    } catch (e) {
      print("Google Sign-In Error: $e");
      return null;
    }
  }
}

