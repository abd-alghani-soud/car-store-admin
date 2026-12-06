import 'package:injectable/injectable.dart';
import '../../../../core/services/api_service.dart';
import '../../domain/entities/login_entity.dart';
import '../models/login_model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginEntity> loginDatasource({
    required String email,
    required String password,
  });
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl extends AuthRemoteDataSource {
  final ApiService apiService;

  AuthRemoteDataSourceImpl({required this.apiService});

  // =================== login ===================
  @override
  Future<LoginEntity> loginDatasource({
    required String email,
    required String password,
  }) async {
    final data = await apiService.post(
      endPoint: 'Auth/login',
      data: {"email": email, "password": password},
    );
    LoginEntity loginEntity;
    loginEntity = LoginModel.fromJson(data);
    return loginEntity;
  }
}
