class ChatModel {
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isRead;

  const ChatModel({
    required this.lastMessage,
    required this.time,
     this.unreadCount =0,
     this.isRead = false,
  });
}
