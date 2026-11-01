import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/global.dart';
import 'stat_box.dart';

// Purple gradient header. Neeche 3 StatBox aadhe bahar nikalte hain (Stack + Positioned).
class GradientHeader extends StatelessWidget {
  final Widget child;

  const GradientHeader({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(gradient: AppColors.purpleGradient),
              padding: EdgeInsets.fromLTRB(
                20,
                MediaQuery.of(context).padding.top + 12,
                20,
                44,
              ),
              child: child,
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: -26,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 12,
                children: [
                  StatBox(value: totalSessions, label: "Total"),
                  StatBox(value: pendingSessions, label: "Pending"),
                  StatBox(value: doneSessions, label: "Done"),
                ],
              ),
            ),
          ],
        ),
        // Pills ke neeche jagah, taake list unke peeche na chhup jaye
        SizedBox(height: 36),
      ],
    );
  }
}
