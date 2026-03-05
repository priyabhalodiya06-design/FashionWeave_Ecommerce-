import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthenticationHelper {
  AuthenticationHelper._();

  static final AuthenticationHelper authenticationHelper =
  AuthenticationHelper._();

  FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  Future<User?> signUpWithEmailPassword(  {
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential =
      await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } catch (e) {
      rethrow;
    }
  }


  // Function to sign in a user using email and password
// Returns a Firebase User if login is successful, otherwise throws an error
  Future<User?> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential =
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      print("FIREBASE LOGIN ERROR: ${e.code}");
      print("FIREBASE LOGIN MESSAGE: ${e.message}");
      throw e.message ?? "Login failed";
    } catch (e) {
      print("UNKNOWN ERROR: $e");
      throw "Something went wrong";
    }
  }



  Future<User?> signInWithGoogle() async {
    try {
      // STEP 1: Trigger Google Sign-In popup
      // This opens the Google account selection screen
        final GoogleSignInAccount? googleUser =
        await GoogleSignIn().signIn();

      // STEP 2: If user cancels the sign-in, googleUser will be null
      if (googleUser == null) return null;

      // STEP 3: Obtain authentication details from the selected Google account
      // This contains the ID token required by Firebase
      final GoogleSignInAuthentication? googleAuth =
      await googleUser?.authentication;

      // STEP 4: Create Firebase credential using Google ID token
      // Firebase uses this credential to authenticate the user
      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth?.idToken,
      );

      // STEP 5: Sign in to Firebase using the Google credential
      // This links the Google account with Firebase Authentication
      final UserCredential userCredential =
      await firebaseAuth.signInWithCredential(credential);

      // STEP 6: Return the authenticated Firebase user
      return userCredential.user;
    } catch (e) {
      // STEP 7: Rethrow error so UI can handle it (Snackbar, dialog, etc.)
      rethrow;
    }
  }




  Future<void> logout() async {
    await firebaseAuth.signOut();
    await GoogleSignIn().signOut();
  }
}


