import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:furiuts_hub/core/constant_functions/navigator_constant.dart';
import 'package:furiuts_hub/core/routes/app_routes.dart';
import 'package:furiuts_hub/core/services/shared_perhmance.dart';
import 'package:furiuts_hub/firebase_options.dart';
import 'package:furiuts_hub/generated/l10n.dart' as l10n;

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await CacheHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
            localizationsDelegates: [
                l10n.S.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: l10n.S.delegate.supportedLocales,
            locale: Locale("ar"),
      title: 'Furiuts Hub',
      theme: ThemeData(
        fontFamily: 'Cairo',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
     navigatorKey: AppNavigator.navigatorKey, // 👈 أهم سطر
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.generateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
   