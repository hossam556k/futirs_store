import 'package:flutter/material.dart';
import 'package:furiuts_hub/features/auth/login/presentation/views/login_view.dart';
import 'package:furiuts_hub/features/auth/sign_up/presentation/refactor/sign_up_view_body.dart';
import 'package:furiuts_hub/features/auth/sign_up/presentation/views/sign_up.dart';
import 'package:furiuts_hub/features/on_boarding/presentation/views/on_boadring_view.dart';
import 'package:furiuts_hub/generated/l10n.dart';
import 'package:furiuts_hub/home_view_test.dart';
import '../../features/splash/presentation/views/splash_view.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String onBoadring='/onBoadring';
  static const String login='/login';
  static const String signup='/signup';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildRoute(const SplashView(), settings);

      case home:
        return _buildRoute(const HomeViewTest(), settings);
            case signup:
        return _buildRoute(const SignUp(), settings);
      
      case onBoadring:
        return _buildRoute(const OnBoadringView(), settings);
         case login:
        return _buildRoute(const LoginView(), settings);
        

      default:
        return _buildRoute(
          Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
          settings,
        );
    }
  }

  static Route<dynamic> _buildRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
    pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Slide + Fade combination animation
        const begin = Offset(1.0, 0.0); // Slide from right
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;

        var tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);

        // Fade animation
        var fadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
            .chain(CurveTween(curve: curve))
            .animate(animation);

        return FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: offsetAnimation,
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }
}