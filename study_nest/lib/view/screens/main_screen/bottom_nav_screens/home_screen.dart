import 'package:flutter/material.dart';

import '../../../../model/study_session_model.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/global.dart';
import '../../../components/bottom_sheets/add_session_sheet.dart';
import '../../../components/gradient_header.dart';
import '../../../components/session_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // + button: bottom sheet kholo, wapas aaya hua session list mein daalo
  Future<void> openAddSessionSheet() async {
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return AddSessionSheet();
      },
    );

    // Close (X) dabane par result null aata hai
    if (result is StudySessionModel) {
      listOfSessions.add(result);
      listOfSessions.sort((a, b) => a.sessionDateTime.compareTo(b.sessionDateTime));
      if (!mounted) return;
      setState(() {});
    }
  }

  // Long press par delete confirmation dialog
  void showDeleteConfirmation(StudySessionModel session) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.pureWhiteColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          contentPadding: EdgeInsets.all(20),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.delete_outline, color: Colors.red, size: 24),
              ),
              SizedBox(height: 16),
              Text(
                "Delete this session?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
              SizedBox(height: 8),
              Text(
                "\"${session.title}\" will be removed from your plan. This can’t be undone.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: AppColors.greyColor),
              ),
              SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        side: BorderSide(color: AppColors.borderColor),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext); // dialog band
                        listOfSessions.removeWhere((e) => e.sessionID == session.sessionID);
                        setState(() {});
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFB42318),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        "Delete",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // Jab koi session na ho ("2b - Empty State")
  Widget emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 14,
        children: [
          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.purpleColor.withValues(alpha: 0.08),
            ),
            // TODO: yahan Lottie animation lagani hai (lottie package)
            child: Icon(Icons.crop_square_rounded, size: 48, color: AppColors.purpleColor),
          ),
          Text(
            "No study sessions yet",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: AppColors.blackColor,
            ),
          ),
          Text(
            "Tap the + button to plan your first session.",
            style: TextStyle(fontSize: 11, color: AppColors.greyColor),
          ),
        ],
      ),
    );
  }

  // Sessions ki list
  Widget sessionList() {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 90),
      itemCount: listOfSessions.length + 1, // +1 = pehli jagah heading
      separatorBuilder: (context, index) => SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Text(
            "Upcoming sessions",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: AppColors.blackColor,
            ),
          );
        }

        // Heading ne index 0 le liya, isliye session ke liye index - 1
        final StudySessionModel session = listOfSessions[index - 1];

        return SessionCard(
          session: session,
          onTap: () {
            // Tap: Pending <-> Done
            session.isDone = !session.isDone;
            setState(() {});
          },
          onLongPress: () {
            showDeleteConfirmation(session);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      floatingActionButton: FloatingActionButton(
        heroTag: 'addSessionFab',
        onPressed: openAddSessionSheet,
        backgroundColor: AppColors.orangeColor,
        foregroundColor: AppColors.pureWhiteColor,
        shape: CircleBorder(),
        child: Icon(Icons.add),
      ),
      body: Column(
        children: [
          GradientHeader(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 3,
              children: [
                Text(
                  "StudyNest",
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.pureWhiteColor.withValues(alpha: 0.8),
                  ),
                ),
                Text(
                  "Hello, $userFirstName!",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.pureWhiteColor,
                  ),
                ),
                Text(
                  "You have $pendingSessions sessions planned.",
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.pureWhiteColor.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: listOfSessions.isEmpty ? emptyState() : sessionList(),
          ),
        ],
      ),
    );
  }
}
