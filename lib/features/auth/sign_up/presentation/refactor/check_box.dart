import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/styles/colors/app_colors.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';

class TermsCheckbox extends StatefulWidget {
  @override
  _TermsCheckboxState createState() => _TermsCheckboxState();
}

class _TermsCheckboxState extends State<TermsCheckbox> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        children: [
             Checkbox(
            value: _isChecked,
            activeColor: AppColors.mainColors,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            onChanged: (val) {
              setState(() {
                _isChecked = val!;
              });
            },
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(fontSize: 13, color: Colors.grey),
                children: [
                  TextSpan(text: 'من خلال إنشاء حساب ، فإنك توافق على ',style: AppText.titlehint.copyWith(
                   color: AppColors.textFromColor
                  )),
                  TextSpan(
                    text: 'الشروط والأحكام الخاصة بنا',
                    style: AppText.subtitle.copyWith(
                      color: AppColors.mainColors,
                    )
                  ),
                ],
              ),
            ),
          ),
       
        ],
      ),
    );
  }
}