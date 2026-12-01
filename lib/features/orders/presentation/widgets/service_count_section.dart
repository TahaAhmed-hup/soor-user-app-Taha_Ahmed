import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/core/widgets/counter_widget.dart';

class ServiceCountSection extends StatelessWidget {
  final int worksCount;
  final int serviceHours;
  final VoidCallback onWorkerMinus;
  final VoidCallback onWorkerPlus;
  final VoidCallback onHoursMinus;
  final VoidCallback onHoursPlus;

  const ServiceCountSection({
    super.key,
    required this.worksCount,
    required this.serviceHours,
    required this.onWorkerMinus,
    required this.onWorkerPlus,
    required this.onHoursMinus,
    required this.onHoursPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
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
              'العدد و المدة',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.appTextSecoundryColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 12.h),
            CounterWidget(
              title: 'عدد الحراس المطلوبين',
              value: worksCount,
              onAdd: onWorkerPlus,
              onMinus: onWorkerMinus,
            ),
            SizedBox(height: 12.h),
            CounterWidget(
              title: 'مدة الخدمة بالساعة',
              value: serviceHours,
              onAdd: onHoursPlus,
              onMinus: onHoursMinus,
            ),
          ],
        ),
      ),
    );
  }
}
