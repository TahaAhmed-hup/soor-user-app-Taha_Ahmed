import 'package:soor_user_app/features/chat/data/models/chat_model.dart';

class MockChats {
  static const List<ChatModel> chats = [
    ChatModel(
      lastMessage: 'خدمة ممتازة',
      time: '13:47',
      unreadCount: 3,
      isRead: true,
    ),
    ChatModel(
      lastMessage: 'خدمة ممتازة',
      time: '13:47',
      unreadCount: 0,
      isRead: true,
    ),
    ChatModel(
      lastMessage: 'خدمة ممتازة',
      time: '13:47',
      unreadCount: 0,
      isRead: false,
    ),
  ];
}
