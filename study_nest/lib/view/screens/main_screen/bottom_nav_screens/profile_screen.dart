import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/global.dart';
import '../../../components/custom_buttons.dart';
import '../../../components/gradient_header.dart';
import '../../auth/login_screen.dart';

// Is screen mein kuch badalta nahi (sirf dikhana hai), isliye StatelessWidget
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Ek safed row: left mein label, right mein value
  Widget infoRow(String label, String value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.pureWhiteColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 12,
        children: [
          Text(label, style: TextStyle(fontSize: 11, color: AppColors.greyColor)),
          Flexible(
            child: Text(
              value,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: AppColors.blackColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            GradientHeader(
              child: Column(
                spacing: 4,
                children: [
                  // Avatar (initials)
                  Container(
                    height: 56,
                    width: 56,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.orangeColor,
                    ),
                    child: Text(
                      userInitials,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                  Text(
                    userName,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.pureWhiteColor,
                    ),
                  ),
                  Text(
                    userEmail,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.pureWhiteColor.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                spacing: 8,
                children: [
                  infoRow("Next session", nextSessionTitle),
                  infoRow("Completion rate", "$completionRate%"),
                  infoRow("Member since", memberSince),
                  SizedBox(height: 8),
                  CustomButtons(
                    buttonColor: AppColors.pureWhiteColor,
                    buttonTextColor: AppColors.indigoColor,
                    borderColor: AppColors.indigoColor,
                    icon: Icons.logout,
                    buttonText: "Logout",
                    onButtonTap: () {
                      // Saari purani screens hata kar Login kholo
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                        (route) => false,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
