import 'package:flutter/material.dart';

class AppColors {
  static final Color purpleColor = Color(0xff4F3FC8);
  static final Color lightPurpleColor = Color(0xff8A7BEA);
  static final Color orangeColor = Color(0xffF5A83A);
  static final Color indigoColor = Color(0xff3D3A9C);

  static final Color backgroundColor = Color(0xffF6F5FB);
  static final Color blackColor = Color(0xff1F1B3A);
  static final Color greyColor = Color(0xff8A88A0);
  static final Color borderColor = Color(0xffE3E3EE);
  static final Color pureWhiteColor = Color(0xffFFFFFF);

  // Status chip colors
  static final Color pendingBgColor = Color(0xffFFF3DC);
  static final Color pendingTextColor = Color(0xffE0921F);
  static final Color doneBgColor = Color(0xffDDF5E6);
  static final Color doneTextColor = Color(0xff2E9E5B);

  // Purple gradient (login + header)
  static final LinearGradient purpleGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [purpleColor, lightPurpleColor],
  );
}
