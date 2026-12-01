import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/const/app_vectors.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';

class MenuItem extends StatelessWidget {
  final String icon;
  final String title;
  final String? trailing;
  final VoidCallback onTap;
  const MenuItem({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 18.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          height: 55.h,
          padding: EdgeInsets.symmetric(horizontal: 17.w),
          decoration: BoxDecoration(
            color: AppColors.appBarColor,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              SvgPicture.asset(
                icon,
                color: AppColors.appTextSecoundryColor,
                width: 16.sp,
                height: 16.sp,
              ),
              SizedBox(width: 9.w),
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontSize: 16.sp),
              ),
              Spacer(),
              if (trailing != null) ...[
                Text(
                  trailing!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.primaryColor,
                  ),
                ),
                SizedBox(width: 8.w),
              ],

              SvgPicture.asset(
                AppVectors.arrowLeft,
                color: trailing != null ? AppColors.primaryColor : Colors.white,
                width: 16.sp,
                height: 16.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
