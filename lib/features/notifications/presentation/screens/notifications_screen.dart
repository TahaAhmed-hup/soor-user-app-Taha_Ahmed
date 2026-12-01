import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/core/widgets/circular_app_bar_button.dart';
import 'package:soor_user_app/features/notifications/data/mock_notifications.dart';
import 'package:soor_user_app/features/notifications/presentation/widgets/notification_date_header.dart';
import 'package:soor_user_app/features/notifications/presentation/widgets/notification_tile.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = MockNotifications.notifications;

    final dates = notifications
        .map((notification) => notification.date)
        .toSet()
        .toList();

    return Scaffold(
      appBar: BasicAppBar(
        titleText: 'الاشعارات',
        leading: Padding(
          padding: EdgeInsets.all(10.w),
          child: CircularAppBarButton(
            icon: Icons.close,
            onPressed: () => context.pop(),
          ),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        itemCount: dates.length,
        itemBuilder: (context, index) {
          final date = dates[index];

          final dateNotifications = notifications
              .where((notification) => notification.date == date)
              .toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NotificationDateHeader(title: date),

              ...dateNotifications.map(
                (notification) => NotificationTile(notification: notification),
              ),
            ],
          );
        },
      ),
    );
  }
}
