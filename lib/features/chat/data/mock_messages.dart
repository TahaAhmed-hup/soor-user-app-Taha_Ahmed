import 'package:soor_user_app/features/chat/data/models/message_model.dart';

class MockMessages {
  static const List<MessageModel> messages = [
    MessageModel(
      text: 'انتظرك فى الموعد إن شاء الله',
      time: '09:15',
      senderName: 'احمد محمد',
      isMine: false,
    ),
    MessageModel(
      text: 'إن شاء الله اكون موجود فى الموعد',
      time: '09:15',
      senderName: 'Soor',
      isMine: true,
    ),
  ];
}
