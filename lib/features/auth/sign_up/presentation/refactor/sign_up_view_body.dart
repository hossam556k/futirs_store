import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/constant_functions/custom_button.dart';
import 'package:furiuts_hub/core/constant_functions/navigator_constant.dart';
import 'package:furiuts_hub/core/routes/app_routes.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';
import 'package:furiuts_hub/features/auth/comman_widget/text_form.dart';
import 'package:furiuts_hub/features/auth/login/presentation/refactor/create_account_text.dart';
import 'package:furiuts_hub/features/auth/login/presentation/refactor/divder.dart';
import 'package:furiuts_hub/features/auth/sign_up/presentation/refactor/check_box.dart';

class SignUpViewBody extends StatefulWidget {  // ✅ غيرها لـ StatefulWidget
  const SignUpViewBody({super.key});

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  bool _isSecure = true; 

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 26),
            TextFormLogin(
              hintText: "الاسم كامل",
              textInputType: TextInputType.text,
              iconData: const Icon(Icons.person_2),
              isObsure: false,
            ),
            const SizedBox(height: 15),
            TextFormLogin(
              hintText: "البريد الالكتروني",
              textInputType: TextInputType.emailAddress,
              iconData: const Icon(Icons.email_outlined),
              isObsure: false,
            ),
            const SizedBox(height: 15),
            TextFormLogin(
              hintText: "كلمه المرور",
              textInputType: TextInputType.visiblePassword,
              isObsure: _isSecure, // ✅
              iconData: GestureDetector(
                onTap: () {
                  setState(() {
                    _isSecure = !_isSecure; 
                  });
                },
                child: Icon(
                  _isSecure ? Icons.visibility_off : Icons.visibility,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TermsCheckbox(),
            const SizedBox(height: 34),
            CustomButton(onPresedClick: () {}, text: "إنشاء حساب جديد"),
            const SizedBox(height: 37),
            CreateAccountText(
              text1: "تمتلك حساب بالفعل؟",
              text2: 'تسجيل الدخول', 
              callback: () { 
                AppNavigator.navigateTo(AppRoutes.login);
               },
            ),
            const SizedBox(height: 37),
          ],
        ),
      ),
    );
  }
}