
import 'package:flutter/material.dart';
import 'package:first_flutter/views/login_screen.dart';
import 'package:first_flutter/views/home_screen.dart';
import 'package:first_flutter/views/profile_screen.dart';
import 'package:first_flutter/views/splash_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String home = '/home';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => SplashScreen(),
        login: (context) => LoginScreen(),
        home: (context) => HomeScreen(),
        profile: (context) => ProfileScreen(),
      };
}
