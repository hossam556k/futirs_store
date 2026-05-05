import 'package:dartz/dartz.dart';
import 'package:furiuts_hub/core/errors/failurs.dart';
import 'package:furiuts_hub/core/services/firebase_auth.dart';
import 'package:furiuts_hub/features/auth/data/models/user_model.dart';
import 'package:furiuts_hub/features/auth/domian/entites/user_entity.dart';
import 'package:furiuts_hub/features/auth/domian/repo/auth_repo.dart';

class AuthRepoImp extends AuthRepo {
  late final AuthRepository authRepository;
  
  @override
  Future<Either<Failurs, UserEntity>> createUserWithEmailAndPassword (String email, 
  String password,
   String name) async {
   var user =  await authRepository.createUserEmailAndPassword(email: email, password: password);
   return right(UserModel.fromFirebaseUser(user!));

  }
}