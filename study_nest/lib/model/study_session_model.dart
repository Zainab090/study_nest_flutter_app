class StudySessionModel {
  final int sessionID;
  String title;
  String description;
  DateTime sessionDateTime;
  bool isDone;

  StudySessionModel({
    required this.sessionID,
    required this.title,
    this.description = "",
    required this.sessionDateTime,
    this.isDone = false,
  });
}
