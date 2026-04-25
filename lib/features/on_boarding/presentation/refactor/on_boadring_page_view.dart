import 'package:flutter/material.dart';
import 'package:furiuts_hub/features/on_boarding/presentation/refactor/page_view_item.dart';

class OnBoadringPageView extends StatefulWidget {
  final PageController? pageController;
  final Function(int)? onPageChanged;

  const OnBoadringPageView({
    super.key,
    this.pageController,
    this.onPageChanged,
  });

  @override
  State<OnBoadringPageView> createState() => _OnBoadringPageViewState();
}

class _OnBoadringPageViewState extends State<OnBoadringPageView> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = widget.pageController ?? PageController();
    _pageController.addListener(_onPageChanged);
  }

  @override
  void dispose() {
    if (widget.pageController == null) {
      _pageController.dispose();
    }
    super.dispose();
  }

  void _onPageChanged() {
    widget.onPageChanged?.call(_pageController.page?.toInt() ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView(
        controller: _pageController,
        children: [
          PageViewItem(
          backgroundImage:"assets/images/Vector.svg", 
          mainImage: "assets/images/fruit basket-amico 1.svg",
          subTitle: "اكتشف تجربة تسوق فريدة مع FruitHUB. استكشف مجموعتنا الواسعة من الفواكه الطازجة الممتازة واحصل على أفضل العروض والجودة العالية.",
          textWidget: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("مرحبا بك في "),
              Text("Fruit"),
              Text("Hub")
            ],
          )
          
          ),
             PageViewItem(
          backgroundImage:"assets/images/Vector (1).svg", 
          mainImage: "assets/images/pineapple-cuate 1.svg",
          subTitle: "نقدم لك أفضل الفواكه المختارة بعناية. اطلع على التفاصيل والصور والتقييمات لتتأكد من اختيار الفاكهة المثالية",
          textWidget: Text("ابحث وتسوق",style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w700,
          ),)
          
          ),
           
        ],
      
      ),
    );
  }
}