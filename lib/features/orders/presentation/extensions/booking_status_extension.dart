import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/enums/booking_status.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';

extension BookingStatusExtension on BookingStatus {
  String get title {
    switch (this) {
      case BookingStatus.guardAccepted:
        return 'قبول الحارس';
      case BookingStatus.guardArrived:
        return 'وصول الحارس';
      case BookingStatus.completed:
        return 'منتهى';
    }
  }

  Color get color {
    switch (this) {
      case BookingStatus.guardAccepted:
        return AppColors.bookingAcceptedColor;
      case BookingStatus.guardArrived:
        return AppColors.bookingArrivedColor;
      case BookingStatus.completed:
        return AppColors.bookingCompletedColor;
    }
  }
}
