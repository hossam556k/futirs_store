import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/constant_functions/navigator_constant.dart';
import 'package:furiuts_hub/core/routes/app_routes.dart';
import 'package:furiuts_hub/core/styles/colors/app_colors.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';
import 'package:furiuts_hub/features/auth/comman_widget/text_form.dart';
import 'package:furiuts_hub/core/constant_functions/custom_button.dart';
import 'package:furiuts_hub/features/auth/login/presentation/refactor/create_account_text.dart';
import 'package:furiuts_hub/features/auth/login/presentation/refactor/divder.dart';
import 'package:furiuts_hub/features/auth/login/presentation/widget/social_button.dart';
import 'package:furiuts_hub/features/auth/sign_up/presentation/views/sign_up.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
    bool _isSecure = true; 

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Column(
          children:  [
           
            SizedBox(height: 26,),
            // Using your custom widget instead of the raw TextFormField
            TextFormLogin(hintText: "البريد الالكتروتي",iconData: Icon(Icons.email_outlined,),textInputType: TextInputType.emailAddress,isObsure: false,),
            SizedBox(height: 15),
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
            ),            SizedBox(height: 16,),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("نسيت كلمه المرور",style: AppText.subtitle.copyWith(
                  color: Color(0xff2D9F5D),
                  fontWeight: FontWeight.w600,
                ),)
              ],
            ),
            SizedBox(height: 34,),
            CustomButton(onPresedClick: (){}, text: "تسجيل الدخول"),
            SizedBox(height: 37,),
         CreateAccountText(text1: "لا تمتلك حساب؟",text2: 'قم بانشا حساب', callback: () { 
          AppNavigator.navigateTo(AppRoutes.signup);
          },),
           SizedBox(height: 37,),
            Divder(),
            SizedBox(height: 22,),
          
            SocialButton(loginWith: "تسجيل الدخول بجوجل" , onClick: (){}, svgPic: "assets/images/Sociwal Icons.svg"),
            SizedBox(height: 16,),
            SocialButton(loginWith: "تسجيل الدخول فسيبوك" , onClick: (){}, svgPic: "assets/images/Social Icons.svg")
      
      
            
          ],
        ),
      ),
    );
  }
}