import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';

class CircularAppBarButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const CircularAppBarButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: AppColors.inputFillColor,
        fixedSize: Size(40.w, 40.h),
        shape: CircleBorder()
      ),
      icon: Icon(
        icon,
        color: Colors.white,
        size: 18.sp,
      ),
    );
  }
}
