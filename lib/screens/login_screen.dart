import 'dart:async'; // Required for the timer
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legaspi_mobprog/screens/home_screen.dart';
import 'package:legaspi_mobprog/widgets/custom_dialogs.dart';
import 'package:legaspi_mobprog/widgets/custom_textformfield.dart';
import '../constants.dart';
import '../widgets/custom_inkwell_button.dart';
import '../widgets/custom_font.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void login() async {
    // Check strict hardcoded credentials (user / user)
    if (usernameController.text == 'user' &&
        passwordController.text == 'user') {
      // --- SHOW THE CAT LOADING DIALOG (GIF VERSION) ---
      showDialog(
        context: context,
        barrierDismissible: false, // User cannot click outside to close it
        builder: (context) {
          return Dialog(
            backgroundColor: Colors.transparent, // Make background clear
            elevation: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // THE CAT ANIMATION (GIF)
                Container(
                  height: 150.h,
                  width: 150.w,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/animation/cat_loading.gif', // <--- Make sure this file exists!
                      fit: BoxFit.contain,
                      // Fallback to prevent crash if image is missing
                      errorBuilder: (context, error, stackTrace) {
                        return const CircularProgressIndicator(
                          color: FB_DARK_PRIMARY,
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                // "Logging in..." Text
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const CustomFont(
                    text: "Logging in...",
                    fontSize: 14,
                    color: FB_DARK_PRIMARY,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      );

      // --- WAIT FOR 3 SECONDS (Fake Loading) ---
      await Future.delayed(const Duration(seconds: 3));

      // --- CLOSE DIALOG & NAVIGATE ---
      if (mounted) {
        Navigator.pop(context); // Close the cat dialog
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => HomeScreen(username: usernameController.text),
          ),
        );
      }
    } else {
      // Show Error Dialog if mismatch
      customDialog(
        context,
        title: 'Error',
        content: 'Username and password does not matched',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SizedBox(
          height: ScreenUtil().screenHeight,
          width: ScreenUtil().screenWidth,
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: ScreenUtil().screenWidth,
                  height: ScreenUtil().setHeight(40),
                  color: FB_DARK_PRIMARY,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(25),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/NUCCIT.png',
                        height: ScreenUtil().setHeight(200),
                      ),
                      SizedBox(height: ScreenUtil().setHeight(30)),
                      CustomTextFormField(
                        height: ScreenUtil().setHeight(10),
                        width: ScreenUtil().setWidth(10),
                        controller: usernameController,
                        validator: (value) => value!.isEmpty
                            ? 'Please enter your username'
                            : null,
                        onSaved: (value) => usernameController.text = value!,
                        fontSize: ScreenUtil().setSp(15),
                        fontColor: FB_DARK_PRIMARY,
                        hintTextSize: ScreenUtil().setSp(15),
                        hintText: 'Username',
                      ),

                      SizedBox(height: ScreenUtil().setHeight(10)),

                      CustomTextFormField(
                        height: ScreenUtil().setHeight(10),
                        width: ScreenUtil().setWidth(10),
                        controller: passwordController,
                        isObscure: true,
                        validator: (value) => value!.isEmpty
                            ? 'Please enter your password'
                            : null,
                        onSaved: (value) => passwordController.text = value!,
                        fontSize: ScreenUtil().setSp(15),
                        fontColor: FB_DARK_PRIMARY,
                        hintTextSize: ScreenUtil().setSp(15),
                        hintText: 'Password',
                      ),

                      SizedBox(height: ScreenUtil().setHeight(50)),

                      CustomInkwellButton(
                        onTap: () {
                          login();
                        },
                        height: ScreenUtil().setHeight(40),
                        width: ScreenUtil().screenWidth,
                        buttonName: 'Login',
                        fontSize: ScreenUtil().setSp(15),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: ScreenUtil().screenWidth,
                  height: ScreenUtil().setHeight(40),
                  color: FB_DARK_PRIMARY,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don\'t have an account? ',
                        style: TextStyle(
                          color: Colors.grey.shade200,
                          fontSize: ScreenUtil().setSp(15),
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Navigator.popAndPushNamed(context, '/register'),
                        child: Text(
                          'Register here',
                          style: TextStyle(
                            color: FB_LIGHT_PRIMARY,
                            fontSize: ScreenUtil().setSp(15),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
