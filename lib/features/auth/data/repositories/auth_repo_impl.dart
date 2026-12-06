import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/repositories/auth_repo.dart';
import '../datasources/auth_remote_data_source.dart';

@Injectable(as: AuthRepo)
class AuthRepoImpl extends AuthRepo {
  final AuthRemoteDataSource authRemoteDataSource;

  AuthRepoImpl({required this.authRemoteDataSource});

  // =================== login ===================
  @override
  Future<Either<Failure, LoginEntity>> loginRepo({
    required String email,
    required String password,
  }) async {
    try {
      LoginEntity loginEntity;
      loginEntity = await authRemoteDataSource.loginDatasource(
        email: email,
        password: password,
      );
      return right(loginEntity);
    } on ServerException catch (e) {
      return left(ServerFailure(mapExceptionToMessage(e.message)));
    } catch (e) {
      return left(ServerFailure(mapExceptionToMessage(e)));
    }
  }
}
