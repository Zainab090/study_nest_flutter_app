import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../model/study_session_model.dart';
import '../../utils/app_colors.dart';

class SessionCard extends StatelessWidget {
  final StudySessionModel session;
  final void Function()? onTap;
  final void Function()? onLongPress;

  const SessionCard({
    super.key,
    required this.session,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat("EEE, d MMM").format(session.sessionDateTime);
    String formattedTime = DateFormat("h:mm a").format(session.sessionDateTime);

    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.pureWhiteColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            // Title + status chip
            Row(
              children: [
                Expanded(
                  child: Text(
                    session.title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.blackColor,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: session.isDone
                        ? AppColors.doneBgColor
                        : AppColors.pendingBgColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    session.isDone ? "Done" : "Pending",
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: session.isDone
                          ? AppColors.doneTextColor
                          : AppColors.pendingTextColor,
                    ),
                  ),
                ),
              ],
            ),

            // Description (sirf tab jab likhi ho)
            if (session.description.isNotEmpty)
              Text(
                session.description,
                style: TextStyle(fontSize: 11, color: AppColors.greyColor),
              ),

            // Date + Time
            Row(
              spacing: 5,
              children: [
                Icon(Icons.calendar_today_outlined, size: 12, color: AppColors.greyColor),
                Text(
                  formattedDate,
                  style: TextStyle(fontSize: 10, color: AppColors.greyColor),
                ),
                SizedBox(width: 8),
                Icon(Icons.schedule, size: 12, color: AppColors.greyColor),
                Text(
                  formattedTime,
                  style: TextStyle(fontSize: 10, color: AppColors.greyColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
