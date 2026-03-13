import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'package:lottie/lottie.dart'; // Make sure this is imported

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    getIsLogin();
    super.initState();
  }

  void getIsLogin() {
    // FIX 1: Changed 20 seconds back to 4 seconds (per Lab Instructions)
    Timer(
      const Duration(seconds: 4),
      () => Navigator.popAndPushNamed(context, '/login'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        padding: const EdgeInsets.all(30),
        height: ScreenUtil().screenHeight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- ENHANCEMENT 1: Custom App Logo ---
            Icon(Icons.phishing, size: 100.sp, color: FB_PRIMARY),
            SizedBox(height: 10.h),
            Text(
              "Fishbook",
              style: TextStyle(
                fontFamily: 'Klavika',
                fontSize: 30.sp,
                fontWeight: FontWeight.bold,
                color: FB_PRIMARY,
              ),
            ),

            SizedBox(height: ScreenUtil().setHeight(120)),

            // --- ENHANCEMENT 2: Custom Lottie Animation ---
            // FIX 2: Replaced CircularProgressIndicator with Lottie
            SizedBox(
              height: 150.h,
              width: 150.w,
              child: Image.asset(
                'assets/animation/cat_loading.gif',
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
