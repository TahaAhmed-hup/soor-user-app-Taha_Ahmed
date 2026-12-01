import 'dart:ui' as ui;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';

class BookingDetailsSection extends StatelessWidget {
  final DateTime? selectedDateTime;
  final VoidCallback onTap;

  const BookingDetailsSection({
    super.key,
    this.selectedDateTime,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: ui.TextDirection.rtl,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: AppColors.appBarColor,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'تفاصيل الحجز',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 16.sp,
                color: AppColors.appTextSecoundryColor,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'وقت و تاريخ بدء الحجز',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 6.h),
            InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(8.r),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: Color(0xFF2E2E2E),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedDateTime == null
                          ? 'إدخل تاريخ الحجز'
                          : '${DateFormat('yyyy/MM/dd').format(selectedDateTime!)} - ${DateFormat('HH:mm').format(selectedDateTime!)}',
                      style: TextStyle(fontSize: 16.sp),
                    ),
                    Icon(
                      Icons.calendar_month_outlined,
                      size: 20.sp,
                      color: AppColors.appTextSecoundryColor,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
