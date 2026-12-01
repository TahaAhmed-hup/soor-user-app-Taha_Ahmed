import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/const/app_icons.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';

class ChatInputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const ChatInputBar({
    super.key,
    required this.controller,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.appNavColor,
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 46.h),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                style: TextStyle(
                 
                  fontSize: 16.sp
                ),
                controller: controller,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: 'رسالتك هنا',
                  filled: true,
                  fillColor: Colors.black,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 14.h,
                  ),
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Container(
              width: 45.w,
                height: 45.h,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              child: IconButton(
                onPressed: () {
                  if (controller.text.trim().isNotEmpty) {
                    onSend;
                  }
                },
                icon: SvgPicture.asset(AppIcons.send, color: Colors.white,width: 18.w,height: 18.h,),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
