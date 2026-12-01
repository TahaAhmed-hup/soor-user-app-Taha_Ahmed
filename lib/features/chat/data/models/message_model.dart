class MessageModel {
  final String text;
  final String time;
  final String senderName;
  final bool isMine;

  const MessageModel({
    required this.text,
    required this.time,
    required this.senderName,
    required this.isMine,
  });
}
