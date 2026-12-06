part of 'auth_cubit.dart';

@immutable
class AuthState extends Equatable {
  final StatusEnum? loginStatus;
  final LoginEntity? loginInf;
  final String? messageError;

  const AuthState({
    this.loginStatus = StatusEnum.initial,
    this.loginInf,
    this.messageError,
  });

  @override
  List<Object?> get props => [loginStatus, loginInf, messageError];

  AuthState copyWith({
    StatusEnum? loginStatus,
    LoginEntity? loginInf,
    String? messageError,
  }) {
    return AuthState(
      loginStatus: loginStatus ?? this.loginStatus,
      loginInf: loginInf ?? this.loginInf,
      messageError: messageError ?? this.messageError,
    );
  }
}
