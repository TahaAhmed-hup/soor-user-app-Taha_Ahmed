import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/core/widgets/basic_app_text_field.dart';
import 'package:soor_user_app/core/widgets/basic_password_field.dart';

class AccountTextField extends StatefulWidget {
  final String title;
  final String hintText;
  final bool isPassword;
  final bool isEditing;

  const AccountTextField({
    super.key,
    required this.title,
    required this.hintText,
    this.isPassword = false,
    this.isEditing = false,
  });

  @override
  State<AccountTextField> createState() => _AccountTextFieldState();
}

class _AccountTextFieldState extends State<AccountTextField> {
  bool isEditing = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontSize: 14.sp),
          ),
          SizedBox(height: 6.h),
          Container(
            height: 40.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: AppColors.inputFillColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                Expanded(
                  child: widget.isPassword
                      ? BasicPasswordField(
                          hintText: widget.hintText,
                          enabled: isEditing,
                        )
                      : BasicAppTextField(
                          hintText: widget.hintText,
                          enabled: isEditing,
                        ),
                ),
                SizedBox(width: 10.w),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  onPressed: () {
                    setState(() {
                      isEditing = !isEditing;
                    });
                  },
                  icon: Icon(
                    isEditing ? Icons.check : Icons.edit_outlined,
                    size: 24.sp,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
