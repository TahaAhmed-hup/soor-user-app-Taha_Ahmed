import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/core/widgets/basic_app_button.dart';
import 'package:soor_user_app/core/widgets/rating_success_bottom_sheet.dart';

Future<void> showRateBottomSheet(BuildContext context) async {
  final ratings = await showModalBottomSheet<Map<String, int>>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => RateBottomSheet(),
  );

  if (ratings != null && context.mounted) {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => RatingSuccessBottomSheet(),
    );
  }
}

class RateBottomSheet extends StatefulWidget {
  const RateBottomSheet({super.key});

  @override
  State<RateBottomSheet> createState() => _RateBottomSheetState();
}

class _RateBottomSheetState extends State<RateBottomSheet> {
  final Map<String, int> ratings = {
    'النظافة': 3,
    'الالتزام بالوقت': 3,
    'أسلوب التعامل': 3,
    'الأمان والثقة': 3,
    'الرضا العام': 3,
  };
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(10.w, 8.h, 10.w, 16.h),
        decoration: BoxDecoration(
          color: AppColors.appBarColor,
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
                  Text(
                    'التقييم',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Icon(Icons.close, color: Colors.white),
                ],
              ),

              ...ratings.keys.map(
                (title) => Padding(
                  padding: EdgeInsets.only(bottom: 5.h),
                  child: _buildRatingRow(title),
                ),
              ),

              SizedBox(height: 8.h),

              BasicAppButton(
                onPressed: () {
                  Navigator.pop(context, Map<String, int>.from(ratings));
                },
                title: 'إرسال',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRatingRow(String title) {
    return Container(
      height: 32.h,
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      decoration: BoxDecoration(
        color: AppColors.appBarColor,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        children: [
          Text(title, style: TextStyle(fontSize: 10.sp)),
          Spacer(),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(5, (index) {
                final startNumber = index + 1;
                final isSelected = startNumber <= ratings[title]!;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      ratings[title] = startNumber;
                    });
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 1.w),
                    child: Icon(
                      Icons.star,
                      size: 18.sp,
                      color: isSelected
                          ? AppColors.primaryColor
                          : AppColors.appTextSecoundryColor,
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
