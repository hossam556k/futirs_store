import 'package:firebase_auth/firebase_auth.dart';
import 'package:furiuts_hub/features/auth/domian/entites/user_entity.dart'; // ✅ ناقص

class UserModel extends UserEntity {
  UserModel({required super.name, required super.email, required super.uId});

  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
      name: user.displayName ?? '',  // ✅ user.displayName مش user.
      email: user.email ?? '',       // ✅ user.email
      uId: user.uid,                 // ✅ user.uid
    );
  }
}