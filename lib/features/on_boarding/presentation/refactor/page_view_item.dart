import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:furiuts_hub/core/constant_functions/navigator_constant.dart';
import 'package:furiuts_hub/core/constant_functions/padding.dart';
import 'package:furiuts_hub/core/routes/app_routes.dart';
import 'package:furiuts_hub/core/services/shared_perhmance.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({super.key, required this.backgroundImage, required this.mainImage, required this.subTitle, required this.textWidget, required this.isVisbale});
  final String backgroundImage;
  final String mainImage;
  final String subTitle;
  final Widget textWidget;
  final bool isVisbale;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(

          width:double.infinity,
          height: MediaQuery.of(context).size.height * 0.5,
          child: Stack(
            children: [
                Positioned.fill(child: 
                SvgPicture.asset(backgroundImage,fit: BoxFit.cover,)),
Positioned(

  left: 0,
  right: 0,
  bottom: 0,
  child: Padding(
    padding: EdgeInsets.symmetric(
      horizontal: MediaQuery.of(context).size.width * 0.1,
    ),
    child: SizedBox(
      height: MediaQuery.of(context).size.height * 0.28,
      child: SvgPicture.asset(
        mainImage,
        fit: BoxFit.contain,
      ),
    ),
  ),
),
                
            Visibility(
              visible: isVisbale,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: horizantialPadding),
                child: GestureDetector(
                  onTap: () {
                    CacheHelper.setData(kIsOnBoadringViewSeen, true);
                    AppNavigator.replaceWith(AppRoutes.login);
                  },
                  child: Text("تخط",style: TextStyle(
                    color: Colors.black
                  ),),
                ),
              ),
            )
          
          
          
            ],
          ),
        ),
        SizedBox(height: 64,),
        textWidget,
        SizedBox(height:24,),
        Padding(
          padding:EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ) ,
          child: Text(subTitle,style: AppText.subtitle,
          textAlign: TextAlign.center,),
        ),
      ],
    );
  }
}