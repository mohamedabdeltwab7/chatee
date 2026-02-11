import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:heyo/features/auth/presentation/pages/signup_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/constants/routes_name.dart';
import 'core/servecies/shared_prefs_helper.dart';
import 'features/auth/presentation/pages/signin_view.dart';
import 'features/friends/presentation/pages/requests_view.dart';
import 'features/user/presentation/pages/user_info_view.dart';
import 'features/chat/presentation/pages/chat_view.dart';
import 'features/home/presentation/pages/home_layout.dart';
import 'features/onboarding/onboarding_view.dart';
import 'features/splash/splash_view.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefsHelper.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp( DevicePreview(builder: (context) => MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: RoutesName.splash,
      routes: {
        RoutesName.splash: (_) => SplashView(),
        RoutesName.onboarding: (_) => OnboardingView(),
        RoutesName.signin: (_) => SigninView(),
        RoutesName.signup: (_) => SignupView(),
        RoutesName.home: (_) => Home(),
        RoutesName.chat: (_) => ChatView(),
        RoutesName.userInfo: (_) => ProfileSetupView(),
      },
    );
  }
}
