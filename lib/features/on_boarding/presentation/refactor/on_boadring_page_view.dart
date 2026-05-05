import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/styles/colors/app_colors.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';
import 'package:furiuts_hub/features/on_boarding/presentation/refactor/page_view_item.dart';

class OnBoadringPageView extends StatelessWidget {
  const OnBoadringPageView({
    super.key,
    required this.pageController,
  });

  final PageController pageController;

  // ✅ دالة مساعدة لتجنب التكرار

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView(
        controller: pageController,
        children: [
          PageViewItem(
            isVisbale: true, // ✅
            backgroundImage: "assets/images/Vector.svg",
            mainImage: "assets/images/fruit basket-amico 1.svg",
            subTitle:
                "اكتشف تجربة تسوق فريدة مع FruitHUB. استكشف مجموعتنا الواسعة من الفواكه الطازجة الممتازة واحصل على أفضل العروض والجودة العالية.",
            textWidget: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("مرحبا بك في ",style: AppText.h1,),
                  Text(" Hub",style: AppText.h1.copyWith(
                    color: AppColors.secondaryColor,
                ),),
                SizedBox(width: 5,),
                Text("Fruits ",style: AppText.h1.copyWith(
                  color: AppColors.secondaryColor
                ),),
                
              ],
            ),
          ),
          PageViewItem(
            isVisbale: false, // ✅ بدلاً من page!.round()
            backgroundImage: "assets/images/Vector (1).svg",
            mainImage: "assets/images/pineapple-cuate 1.svg",
            subTitle:
                "نقدم لك أفضل الفواكه المختارة بعناية. اطلع على التفاصيل والصور والتقييمات لتتأكد من اختيار الفاكهة المثالية",
            textWidget: Text(
              "ابحث وتسوق",
              style: AppText.h1,
            ),
          ),
        ],
      ),
    );
  }
}