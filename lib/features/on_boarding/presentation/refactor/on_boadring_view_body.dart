import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/constant_functions/navigator_constant.dart';
import 'package:furiuts_hub/core/constant_functions/padding.dart';
import 'package:furiuts_hub/core/routes/app_routes.dart';
import 'package:furiuts_hub/core/services/shared_perhmance.dart';
import 'package:furiuts_hub/core/styles/colors/app_colors.dart';
import 'package:furiuts_hub/features/on_boarding/presentation/refactor/on_boadring_page_view.dart';
import 'package:furiuts_hub/features/on_boarding/presentation/widgets/custom_button.dart';
import 'package:furiuts_hub/features/on_boarding/presentation/widgets/dots_indicator.dart';

class OnBoadringViewBody extends StatefulWidget {
  const OnBoadringViewBody({super.key});

  @override
  State<OnBoadringViewBody> createState() => _OnBoadringViewBodyState();
}

class _OnBoadringViewBodyState extends State<OnBoadringViewBody> {
  late PageController pageController;
  var currentPage=0;

  @override
  void initState() {
    pageController =PageController();
    pageController.addListener(
  
    (){
      currentPage= pageController.page!.round();
      setState(() {

      });
    });
    super.initState();
    
  }
@override
  void dispose() {
    // TODO: implement dispose
    pageController.dispose(); 
    super.dispose();
  }

  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        OnBoadringPageView(pageController: pageController,),
      DotsIndicator(
  numberOfDots: 2,
  activeColor: AppColors.mainColors,
  inactiveColor: currentPage == 1
      ? AppColors.mainColors
      : AppColors.mainColors.withOpacity(0.5),
  currentIndex: currentPage,
),
        SizedBox(height: 29,),
        Visibility(
          visible: currentPage==1?true:false,
          child: Padding(padding:EdgeInsets.symmetric(
            horizontal: horizantialPadding
          ),child:  CustomButton(onPresedClick: (){
            CacheHelper.setData(kIsOnBoadringViewSeen, true);
            AppNavigator.replaceWith(AppRoutes.login);
          }, text: "ابدا الان"),
          
          ),
        ), 
            SizedBox(height: 24,)     
        

        
        
      ],
    );
  }
}