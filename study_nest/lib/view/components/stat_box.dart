import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

// Chhota gol box: upar number, neeche label (Total / Pending / Done)
class StatBox extends StatelessWidget {
  final int value;
  final String label;

  const StatBox({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      padding: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.pureWhiteColor,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "$value",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.blackColor,
            ),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 10, color: AppColors.greyColor),
          ),
        ],
      ),
    );
  }
}
