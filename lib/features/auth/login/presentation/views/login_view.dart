import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';
import 'package:furiuts_hub/features/auth/login/presentation/refactor/login_view_body.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("تسجيل الدخول",style: AppText.h1,),
       
        leading: Icon(Icons.arrow_back_ios_new),
        
      ),
      body:SafeArea(child: LoginViewBody()),
    );
  }
}