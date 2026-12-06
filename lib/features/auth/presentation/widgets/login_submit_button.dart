import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/my_color.dart';
import '../../../../core/enums/status_enum.dart';
import '../../../../core/services/dependecies.dart';
import '../../../../core/services/shared_preferences_service.dart';
import '../../../../core/widgets/error_message_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/main_button.dart';
import '../manager/auth_cubit/auth_cubit.dart';

class LoginSubmitButton extends StatelessWidget {
  const LoginSubmitButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      bloc: getIt<AuthCubit>(),
      listener: (context, state) async {
        if (state.loginStatus == StatusEnum.success) {
          if (state.loginInf != null && state.loginInf!.token.isNotEmpty) {
            await SharedPreferencesService.storeToken(state.loginInf!.token);
          }
          if (context.mounted) {
          }
        }
      },
      builder: (context, state) {
        final isLoading = state.loginStatus == StatusEnum.loading;
        if (isLoading) {
          return const LoadingWidget();
        }
        return Column(
          children: [
            if (state.loginStatus == StatusEnum.failure) ...[
              ErrorMessageWidget(messageError: state.messageError!),
              const SizedBox(height: 16),
            ],
            MainButton(
              text: 'Login',
              textColor: MyColor.background,
              fontSize: 14,
              fontWeight: FontWeight.normal,
              width: 330,
              height: 50,
              color: MyColor.accentBlue,
              borderRadius: BorderRadius.circular(22),
              onPressed: onPressed,
            ),
          ],
        );
      },
    );
  }
}
