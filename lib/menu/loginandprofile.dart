import 'package:flutter/material.dart';
import 'package:leducmanh_testappphone/loginandprofile/login_page_api.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LoginPageAPI(); // Sử dụng bài login API + profile
  }
}
