import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../../components/custom_buttons.dart';
import '../../components/custom_text_field.dart';
import '../main_screen/bottom_nav_home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController(text: "taba@studynest.app");
  TextEditingController passwordController = TextEditingController(text: "123456");

  bool isPasswordHidden = true;
  bool isLoading = false; // true hone par "Loading State" wali screen dikhti hai

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  onEyeTapped() {
    isPasswordHidden = !isPasswordHidden;
    setState(() {});
  }

  Future<void> onLoginTapped() async {
    setState(() {
      isLoading = true;
    });

    // Fake server delay (1.5 second)
    await Future.delayed(Duration(milliseconds: 1500));

    // Agar is dauran screen band ho gayi ho to aage mat barho
    if (!mounted) return;

    // pushReplacement: Login hata kar Home lagao, taake back dabane par login wapas na aaye
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => BottomNavHome()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: AppColors.purpleGradient),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  // Logo circle
                  Container(
                    padding: EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.pureWhiteColor.withValues(alpha: 0.2),
                    ),
                    child: Icon(
                      Icons.crop_square_rounded,
                      size: 28,
                      color: AppColors.pureWhiteColor,
                    ),
                  ),
                  Text(
                    "StudyNest",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.pureWhiteColor,
                    ),
                  ),
                  Text(
                    "Welcome back! Plan your study sessions and\nstay on track.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.pureWhiteColor.withValues(alpha: 0.8),
                    ),
                  ),
                  SizedBox(height: 28),

                  CustomTextField(
                    hintText: "Email",
                    textFieldController: emailController,
                    fillColor: AppColors.pureWhiteColor,
                    showBorder: false,
                    borderRadius: 28,
                  ),
                  CustomTextField(
                    hintText: "Password",
                    textFieldController: passwordController,
                    fillColor: AppColors.pureWhiteColor,
                    showBorder: false,
                    borderRadius: 28,
                    isObscure: isPasswordHidden,
                    suffixIcon: isPasswordHidden
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    onSuffixTap: () {
                      onEyeTapped();
                    },
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "Forgot password?",
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.pureWhiteColor,
                      ),
                    ),
                  ),

                  CustomButtons(
                    buttonColor: AppColors.orangeColor,
                    buttonTextColor: AppColors.blackColor,
                    buttonText: "Login",
                    isLoading: isLoading,
                    loadingText: "Signing in…",
                    onButtonTap: onLoginTapped,
                  ),

                  RichText(
                    text: TextSpan(
                      text: "New here? ",
                      style: TextStyle(fontSize: 12, color: AppColors.pureWhiteColor),
                      children: [
                        TextSpan(
                          text: "Sign up",
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: AppColors.pureWhiteColor,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Sign up screen is not part of this design")),
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
