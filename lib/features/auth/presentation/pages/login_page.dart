import 'package:flutter/material.dart';
import '../../../../core/constants/my_color.dart';
import '../widgets/login_page_body.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: MyColor.background, body: LoginPageBody());
  }
}
