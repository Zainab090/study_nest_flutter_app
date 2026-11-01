import 'dart:math';

import '../model/study_session_model.dart';

// ---------------- Logged in user (fake data) ----------------
String userName = "Taba Sualeh";
String userEmail = "taba@studynest.app";
String memberSince = "Sep 2026";

// "Taba Sualeh" -> "TS"
String get userInitials {
  List<String> parts = userName.trim().split(" ");
  String initials = "";
  for (String part in parts) {
    if (part.isNotEmpty && initials.length < 2) {
      initials = initials + part[0].toUpperCase();
    }
  }
  return initials;
}

// "Taba Sualeh" -> "Taba"
String get userFirstName => userName.trim().split(" ")[0];

// ---------------- All study sessions (in memory) ----------------
List<StudySessionModel> listOfSessions = <StudySessionModel>[
  StudySessionModel(
    sessionID: Random().nextInt(1000000),
    title: "Data Structures revision",
    description: "Chapters 4–5, practice tree problems",
    sessionDateTime: DateTime(2026, 10, 12, 16, 0),
  ),
  StudySessionModel(
    sessionID: Random().nextInt(1000000),
    title: "Flutter quiz prep",
    description: "Review ListView and Navigator",
    sessionDateTime: DateTime(2026, 10, 13, 18, 30),
  ),
  StudySessionModel(
    sessionID: Random().nextInt(1000000),
    title: "Calculus problem set",
    description: "Exercise 7.2, questions 1–10",
    sessionDateTime: DateTime(2026, 10, 14, 10, 0),
    isDone: true,
  ),
  StudySessionModel(
    sessionID: Random().nextInt(1000000),
    title: "Group project meeting",
    description: "Finalize slides with the team",
    sessionDateTime: DateTime(2026, 10, 15, 14, 0),
  ),
];

// ---------------- Stats (list se calculate hote hain) ----------------
int get totalSessions => listOfSessions.length;

int get doneSessions {
  int count = 0;
  for (StudySessionModel session in listOfSessions) {
    if (session.isDone) {
      count++;
    }
  }
  return count;
}

int get pendingSessions => totalSessions - doneSessions;

int get completionRate {
  if (totalSessions == 0) {
    return 0;
  }
  return ((doneSessions / totalSessions) * 100).round();
}

// Sabse pehla pending session (date ke hisaab se)
String get nextSessionTitle {
  List<StudySessionModel> pendingList = [];
  for (StudySessionModel session in listOfSessions) {
    if (!session.isDone) {
      pendingList.add(session);
    }
  }
  if (pendingList.isEmpty) {
    return "—";
  }
  pendingList.sort((a, b) => a.sessionDateTime.compareTo(b.sessionDateTime));
  return pendingList.first.title;
}
