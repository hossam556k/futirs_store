import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:furiuts_hub/core/constant_functions/navigator_constant.dart';
import 'package:furiuts_hub/core/constant_functions/padding.dart';
import 'package:furiuts_hub/core/gen/assets.gen.dart';
import 'package:furiuts_hub/core/animations/animations.dart';
import 'package:furiuts_hub/core/routes/app_routes.dart';
import 'package:furiuts_hub/core/services/shared_perhmance.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeSplash();
  }

  void _setupAnimations() {
    // Create controllers
    _fadeController = AnimationUtils.createFadeController(this);
    _scaleController = AnimationUtils.createScaleController(this);

    // Create animations
    _fadeAnimation = AnimationUtils.createFadeAnimation(_fadeController);
    _scaleAnimation = AnimationUtils.createScaleAnimation(
      _scaleController,
      begin: 0.3,
      end: 1.0,
    );

    // Start animations
    _fadeController.forward();
    _scaleController.forward();
  }

  void _initializeSplash() {
    // Simulate app initialization
    Future.delayed(const Duration(seconds: 3), () {
      
 if (mounted) {
    _navigateToHome();
  }      
    });
  }

  void _navigateToHome() {
    bool isOnBoadringView = CacheHelper.getData(kIsOnBoadringViewSeen) ?? false;
    if(isOnBoadringView){
    AppNavigator.replaceWith(AppRoutes.login);

    }else {
      AppNavigator.replaceWith(AppRoutes.onBoadring);
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [SvgPicture.asset(Assets.images.plants)],
            ),
            SvgPicture.asset(Assets.images.logo),
            SvgPicture.asset(Assets.images.CircleBorder)
          ],
        ),
      ),
    );
  }
}