import 'package:furiuts_hub/core/errors/failurs.dart';
import 'package:dartz/dartz.dart';

import 'package:furiuts_hub/features/auth/domian/entites/user_entity.dart';

abstract class AuthRepo {
  Future<Either<Failurs,UserEntity>> createUserWithEmailAndPassword(
      String email, String password);
  

}
