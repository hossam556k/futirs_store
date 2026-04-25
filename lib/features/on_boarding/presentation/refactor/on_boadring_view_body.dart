import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/constant_functions/padding.dart';
import 'package:furiuts_hub/core/styles/colors/app_colors.dart';
import 'package:furiuts_hub/features/on_boarding/presentation/refactor/on_boadring_page_view.dart';
import 'package:furiuts_hub/features/on_boarding/presentation/widgets/custom_button.dart';
import 'package:furiuts_hub/features/on_boarding/presentation/widgets/dots_indicator.dart';

class OnBoadringViewBody extends StatelessWidget {
  const OnBoadringViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          OnBoadringPageView(),
          DotsIndicator(numberOfDots: 2,
          
          
          activeColor: AppColors.mainColors,inactiveColor: AppColors.mainColors.withOpacity(0.5), currentIndex: 0,
          ),
          
          SizedBox(height: 29,),
          Padding(padding:EdgeInsetsGeometry.symmetric(
            horizontal: horizantialPadding
          ),child:  CustomButton(onPresedClick: (){}, text: "ابدا الان"),
          
          ), 
              SizedBox(height: 24,)     
          

          
          
        ],
      ),
    );
  }
}