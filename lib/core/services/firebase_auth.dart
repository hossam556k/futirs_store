import 'package:firebase_auth/firebase_auth.dart';
import 'package:furiuts_hub/core/errors/exception.dart'; // ✅ لازم يكون موجود

// ✅ اسم مختلف تماماً عن FirebaseAuth
class AuthRepository {

  // ✅ instance من الـ package مش من كلاسك
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> createUserEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;

    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
       throw CustomException(message: "The password provied is too weak.");
      } else if (e.code == 'email-already-in-use') {
        throw CustomException(message: "email is invaild");
      }
      return null;

    } catch (e) {
      print(e);
      return null;
    }
  }
}