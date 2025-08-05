import 'package:chatify/firebase/helper.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class AuthResult {
  late final bool authentication_result;
  final String? message;

  AuthResult({required this.authentication_result, required this.message});
}

class Repository extends Helper {
  FirebaseAuth auth = FirebaseAuth.instance;
  final User = FirebaseAuth.instance.currentUser;

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential usr = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (usr.user != null) {
        //! important step to send the details of the logged in user directly to firestore upon login
        await FirebaseFirestore.instance
            .collection('Users')
            .doc(User!.uid)
            .set({
              'User_email': User!.email,
              'User_name': User!.displayName ?? '',
              'created_at': FieldValue.serverTimestamp(),
            });
        await usr.user?.reload();
        return AuthResult(
          authentication_result: true,
          message: 'Auth Result Successfull',
        );
      } else {
        return AuthResult(
          authentication_result: false,
          message: 'User Not Found!',
        );
      }
    } on FirebaseException catch (e) {
      return AuthResult(
        authentication_result: false,
        message: ErrorHelperMessage(e),
      );
    }
  }

  Future<AuthResult> register({
    required String email,
    required String password,
    required String fullname,
  }) async {
    try {
      UserCredential usr = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (usr.user != null) {
        usr.user?.reload();
        usr.user?.updateDisplayName(fullname);
        return AuthResult(
          authentication_result: true,
          message: 'New User Created Successfully',
        );
      } else {
        return AuthResult(
          authentication_result: false,
          message: 'Something Went Wrong Try again later',
        );
      }
    } on FirebaseException catch (e) {
      return AuthResult(
        authentication_result: false,
        message: ErrorHelperMessage(e),
      );
    }
  }

  Future<void> signout() async {
    auth.signOut();
  }
}
