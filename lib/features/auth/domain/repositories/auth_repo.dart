import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/login_entity.dart';

abstract class AuthRepo {
  Future<Either<Failure, LoginEntity>> loginRepo({
    required String email,
    required String password,
  });
}
