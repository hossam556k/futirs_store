import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/styles/colors/app_colors.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';

// 1. Your Custom Reusable Text Field
class TextFormLogin extends StatelessWidget {
  const TextFormLogin({super.key, required this.hintText, required this.textInputType, required this.iconData, required this.isObsure});
  
  final String hintText;
  final TextInputType textInputType;
  final Widget iconData;
  final bool isObsure;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      
      // Limits width to 70% of the screen
      width: MediaQuery.of(context).size.width * 0.9, 
      child: TextFormField(
        keyboardType: textInputType,
        obscureText: isObsure,
        
        decoration: InputDecoration(
          suffixIcon: iconData,
          hintText: hintText,
          
          hintStyle: AppText.titlehint.copyWith(
            color: AppColors.textFromColor,
          ),
            
          filled: true,
          fillColor: AppColors.backgroundColor,
          enabledBorder: OutlineInputBorder(
      
            borderRadius: BorderRadius.circular(4.0),
            borderSide:  BorderSide(
              color: AppColors.borederColor
              ,
              
              width: 1.5,
            ),
          ),
          focusedBorder:  OutlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.borederColor,
              width: 2.0,
            ),
            
          ),
        ),
      ),
    );
  }
}