import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/enums/status_enum.dart';
import '../../../../../core/services/shared_preferences_service.dart';
import '../../../domain/entities/login_entity.dart';
import '../../../domain/usecases/login_use_case.dart';

part 'auth_state.dart';

@lazySingleton
class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.loginUseCase}) : super(AuthState());
  final LoginUseCase loginUseCase;

  //========================LoginCubit========================
  Future<void> login({required String email, required String password}) async {
    emit(state.copyWith(loginStatus: StatusEnum.loading));
    final result = await loginUseCase.call(email: email, password: password);
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            messageError: failure.message,
            loginStatus: StatusEnum.failure,
          ),
        );
      },
      (loginInf) async {
        if (loginInf.token.isNotEmpty) {
          await SharedPreferencesService.storeToken(loginInf.token);
        }
        emit(
          state.copyWith(loginInf: loginInf, loginStatus: StatusEnum.success),
        );
      },
    );
  }

  void resetAuthState() {
    emit(AuthState());
  }
}
