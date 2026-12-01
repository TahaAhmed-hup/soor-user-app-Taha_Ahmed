class NotificationModel {
  final String title;
  final String message;
  final String time;
  final String date;
  final bool isUnread;

  const NotificationModel({
    required this.title,
    required this.message,
    required this.time,
    required this.date,
    this.isUnread = false
  });
}
