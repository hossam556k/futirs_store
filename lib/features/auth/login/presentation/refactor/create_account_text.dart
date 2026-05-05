import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/styles/colors/app_colors.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';

class CreateAccountText extends StatelessWidget {
  const CreateAccountText({super.key, required this.text1, required this.text2, required this.callback});
  final String text1;
  final String text2;
  final VoidCallback callback;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text1,
          style: AppText.body.copyWith(fontWeight: FontWeight.w400),
        ),
        const SizedBox(width: 3),
        InkWell(
          onTap: callback, // ✅ مش محتاج () => callback
          child: Text(
            text2,
            style: AppText.body.copyWith(
              fontWeight: FontWeight.w400,
              color: AppColors.mainColors,
            ),
          ),
        ),
      ],
    );
  }
}