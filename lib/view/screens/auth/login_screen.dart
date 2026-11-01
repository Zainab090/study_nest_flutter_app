
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:study_nest/utils/app_assets.dart';
import 'package:study_nest/utils/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child:Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF3F3D9E), // color/blue/43
                  Color(0xFF6B5BD6), // color/blue/60
                  Color(0xFF8E7CF0), // color/blue/71
                ],
              ),
            ),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.lightPurple

                  ),
                   child: SvgPicture.asset(AppAssets.messageIcon,),
                ),
                Text("StudyNest",style: TextStyle(color: Colors.white),),
                Text("Welcome back! Plan your study sessions and stay on track",style: TextStyle(color: Colors.white),),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(color: Color(0xFF3F3D9E)),
                  decoration: InputDecoration(
                    hintText: 'taba@studynest.app',
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
                    // Controls the high corner-rounding
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28.0),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 16), // Space between fields

                TextField(
                  style: const TextStyle(color: Color(0xFF3F3D9E)),
                  decoration: InputDecoration(
                    hintText: '123456',
                    hintStyle: TextStyle(color: const Color(0xFF3F3D9E).withOpacity(0.6)),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28.0),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                Text("forgot password?",style: TextStyle(color: Colors.white),),
                Container(
                  padding: EdgeInsets.all(25),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.yellowButton,
                  ),
                    child:Text("Login",style: TextStyle(
                      color: Colors.white
                    ),),
                ),
                Text("New here? Sign up",style: TextStyle(color: Colors.white),)
              ],
            ),
          ) ),
    );
  }
}





