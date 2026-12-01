import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/core/widgets/basic_app_button.dart';
import 'package:soor_user_app/core/widgets/counter_widget.dart';

class ExtendTimeBottomSheet extends StatefulWidget {
  const ExtendTimeBottomSheet({super.key});

  @override
  State<ExtendTimeBottomSheet> createState() => _ExtendTimeBottomSheetState();
}

class _ExtendTimeBottomSheetState extends State<ExtendTimeBottomSheet> {
  int selectedHours = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: AppColors.appBarColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 45.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.appTextSecoundryColor,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'مد وقت اضافي',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  IconButton(onPressed: context.pop, icon: Icon(Icons.close)),
                ],
              ),
              SizedBox(height: 20.h),

              CounterWidget(
                title: 'مدة الخدمة بالساعة',
                value: selectedHours,
                onAdd: () {
                  setState(() {
                    selectedHours++;
                  });
                },
                onMinus: () {
                  if (selectedHours > 0) {
                    setState(() {
                      selectedHours--;
                    });
                  }
                },
              ),

              SizedBox(height: 16.h),
              BasicAppButton(
                onPressed: () {
                  Navigator.pop(context, selectedHours);
                },
                title: 'تأكيد',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
