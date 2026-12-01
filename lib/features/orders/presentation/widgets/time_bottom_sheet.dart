import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/core/widgets/basic_app_button.dart';
import 'package:soor_user_app/features/orders/data/mock_data.dart';
import 'package:soor_user_app/core/widgets/choice_chip_group.dart';

class TimeBottomSheet extends StatefulWidget {
  const TimeBottomSheet({super.key});

  @override
  State<TimeBottomSheet> createState() => _TimeBottomSheetState();
}

class _TimeBottomSheetState extends State<TimeBottomSheet> {
  int selectedTimeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Material(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        clipBehavior: Clip.antiAlias,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'اختر الوقت',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                      ),
                    ),
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: Icon(Icons.close,color: Colors.white,),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                ChoiceChipGroup(
                  options: MockData.availbleTimes,
                  selectedIndex: selectedTimeIndex,
                  layout: ChipLayout.wrap,
                  onChanged: (index) {
                    setState(() {
                      selectedTimeIndex = index;
                    });
                  },
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    BasicAppButton(
                      onPressed: () => context.pop(
                        MockData.availbleTimes[selectedTimeIndex],
                      ),
                      title: 'حفظ',
                    ),
                    SizedBox(width: 16.w),
                    BasicAppButton(
                      backgroundColor: Colors.transparent,
                      borderColor: AppColors.primaryColor,
                      textColor: AppColors.primaryColor,
                      onPressed: () => context.pop(),
                      title: 'السابق',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
