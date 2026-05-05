import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';
import 'package:furiuts_hub/features/auth/sign_up/presentation/refactor/sign_up_view_body.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("انشا حساب",style: AppText.h1,),
        leading: Icon(Icons.arrow_back_ios_new_outlined),
      ),
      body: SafeArea(child: SignUpViewBody()),
    );
  }
}