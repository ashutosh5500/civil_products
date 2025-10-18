
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:first_flutter/routes/app_routes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      Duration(seconds: 2),
      () => Navigator.of(context).pushReplacementNamed(AppRoutes.login),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: AlwaysStoppedAnimation(1.0), // Replace with your animation
          child: FlutterLogo(size: 100.w),
        ),
      ),
    );
  }
}