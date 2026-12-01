import 'package:soor_user_app/features/notifications/data/models/notification_model.dart';

class MockNotifications {
  static const List<NotificationModel> notifications = [
    NotificationModel(
      title: 'تم قبول الطلب بنجاح',
      message: 'الحارس فى طريقه اليك',
      time: '13.47',
      date: 'اليوم',
      isUnread: true,
    ),
    NotificationModel(
      title: 'تم قبول الطلب بنجاح',
      message: 'الحارس فى طريقه اليك',
      time: '13.47',
      date: 'اليوم',
      isUnread: true,
    ),
    NotificationModel(
      title: 'تم قبول الطلب بنجاح',
      message: 'الحارس فى طريقه اليك',
      time: '13.47',
      date: 'امس',
    ),
    NotificationModel(
      title: 'تم قبول الطلب بنجاح',
      message: 'الحارس فى طريقه اليك',
      time: '13.47',
      date: 'امس',
    ),
    NotificationModel(
      title: 'تم قبول الطلب بنجاح',
      message: 'الحارس فى طريقه اليك',
      time: '13.47',
      date: '30-10-2025',
    ),
  ];
}
