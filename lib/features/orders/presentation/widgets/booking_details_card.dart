
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';

class BookingDetailsCard extends StatefulWidget {
  const BookingDetailsCard({super.key});

  @override
  State<BookingDetailsCard> createState() => _BookingDetailsCardState();
}

class _BookingDetailsCardState extends State<BookingDetailsCard> {
  bool _showMore = false;


  @override
  Widget build(BuildContext context) {
    return _buildBookingDetails();
  }

  Widget _buildBookingDetails() {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: AppColors.appBarColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.inputFillColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'تفاصيل الحجز',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.appTextSecoundryColor,
                ),
              ),
              Text(
                '1550 ريال',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.primaryColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          _buildDetailPair(
            'وقت وتاريخ بدء الحجز',
            '26/10/2022 3:00pm',
            'عدد الحراس',
            '3 أفراد',
          ),

          AnimatedSize(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: _showMore
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 12.h),
                      _buildDetailPair(
                        'مدة الخدمة',
                        '4 ساعات',
                        'المنسق',
                        'نعم',
                      ),
                      SizedBox(height: 12.h),
                      _buildDetailPair(
                        'نوع اللبس',
                        'رسمي',
                        'اللغة المطلوبة',
                        'عربي',
                      ),
                      SizedBox(height: 12.h),
                      _buildDetailItem('ملاحظات إضافية', 'الملاحظات تكتب هنا'),
                    ],
                  )
                : SizedBox.shrink(),
          ),

          SizedBox(height: 12.h),
          GestureDetector(
            onTap: () {
              setState(() {
                _showMore = !_showMore;
              });
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _showMore ? 'عرض أقل' : 'عرض المزيد',
                  style: TextStyle(fontSize: 14.sp),
                ),
                SizedBox(width: 5.w),
                Icon(
                  _showMore
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: AppColors.appTextColor,
                  size: 22.sp,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColors.appTextSecoundryColor,
          ),
        ),
        SizedBox(height: 8.h),
        Text(value, style: TextStyle(fontSize: 14.sp)),
      ],
    );
  }

  Widget _buildDetailPair(
    String title1,
    String value1,
    String title2,
    String value2,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildDetailItem(title1, value1)),
        SizedBox(width: 48.w),
        Expanded(child: _buildDetailItem(title2, value2)),
      ],
    );
  }

}