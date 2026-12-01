import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/const/app_images.dart';
import 'package:soor_user_app/core/widgets/basic_app_button.dart';

class RatingSuccessBottomSheet extends StatelessWidget {
  const RatingSuccessBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 45.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.white54,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),

            SizedBox(height: 8.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('التقييم', style: TextStyle(fontSize: 14.sp)),
                Icon(Icons.close, color: Colors.white),
              ],
            ),

            SizedBox(height: 12.h),
            Image.asset(
              AppImages.ratingSuccess,
              width: 184.w,
              height: 184.h,
              fit: BoxFit.contain,
            ),

            SizedBox(height: 16.h),
            Text(
              'تم إرسال تقييمك بنجاح',
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 24.h),

            BasicAppButton(
              onPressed: () => Navigator.pop(context),
              title: 'اغلاق',
            ),
          ],
        ),
      ),
    );
  }
}
