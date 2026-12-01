import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';

class NotesTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  const NotesTextField({
    super.key,
    required this.controller,
    this.hintText = 'ملاحظات اضافية هنا...',
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(textDirection: TextDirection.rtl,
     child: TextField(
      controller: controller,
      minLines: 4,
      maxLines: 4,
      textAlign: TextAlign.start,
      textDirection: TextDirection.rtl,
      style: TextStyle(
        fontSize: 14.sp
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: 16.sp,
          color: AppColors.appTextSecoundryColor
        ),
        filled: true,
        fillColor: AppColors.appBarColor,
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w,vertical: 12.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(
            color: AppColors.primaryColor,
            width: 1.w
          )
        ),
      ),
     )
     );
  }
}
