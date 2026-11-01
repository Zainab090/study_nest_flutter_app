import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import 'bottom_nav_screens/home_screen.dart';
import 'bottom_nav_screens/profile_screen.dart';

class BottomNavHome extends StatefulWidget {
  const BottomNavHome({super.key});

  @override
  State<BottomNavHome> createState() => _BottomNavHomeState();
}

class _BottomNavHomeState extends State<BottomNavHome> {
  int _selectedIndex = 0;

  final List<Widget> listOfScreens = [
    HomeScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool isSelected = _selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => _onItemTapped(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? AppColors.purpleColor : AppColors.greyColor,
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? AppColors.purpleColor : AppColors.greyColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Tab badalne par screen dobara banti hai, isliye global list se fresh data milta hai
      body: listOfScreens[_selectedIndex],
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          height: 68,
          decoration: BoxDecoration(
            color: AppColors.pureWhiteColor,
            border: Border(
              top: BorderSide(color: AppColors.borderColor, width: 0.8),
            ),
          ),
          child: Row(
            children: [
              _buildNavItem(icon: Icons.home_outlined, label: "Home", index: 0),
              _buildNavItem(icon: Icons.person_outline, label: "Profile", index: 1),
            ],
          ),
        ),
      ),
    );
  }
}
