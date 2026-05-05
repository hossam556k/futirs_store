import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({super.key, required this.loginWith,  required this.onClick, required this.svgPic});
  final String loginWith;
  final VoidCallback onClick;
  final String svgPic;

  @override
  Widget build( BuildContext context) {
    return SizedBox(
      height: 54,
      width: double.infinity,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Color(0xffFFFFFF),
          shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Color(0xffDDDFDF),
        ),
          borderRadius: BorderRadius.circular(16),
          
          
        ),
        ),
         onPressed: onClick, child:
      Row(
        children: [
                    SizedBox(width: 16  ,),

          SvgPicture.asset(svgPic),
          SizedBox(width: 60  ,),
          Text(loginWith,style: AppText.body.copyWith(
            color: Colors.black
          ),),
        ],

      )),
      
    );
  }
}