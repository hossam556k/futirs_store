import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/styles/colors/app_colors.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.onPresedClick, required this.text});
  final VoidCallback onPresedClick;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: TextButton(style:TextButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)
        ),
        backgroundColor: AppColors.mainColors,
       
        
      ), onPressed: onPresedClick, child: Text(text,style: AppText.body.copyWith(
        color: Colors.white,
      )),
    
      
      ),
    );
  }
}