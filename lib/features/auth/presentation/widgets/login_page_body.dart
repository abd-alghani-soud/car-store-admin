import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/my_color.dart';
import '../../../../core/constants/my_images.dart';
import 'login_form_section.dart';

class LoginPageBody extends StatelessWidget {
  const LoginPageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 120),
            SvgPicture.asset(MyImages.logIcon),
            SizedBox(height: 30),
            Text(
              'Welcome Back',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: MyColor.textPrimary,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Log in to your account using email',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: MyColor.textSecondary),
            ),
            SizedBox(height: 30),
            LoginFormSection(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
