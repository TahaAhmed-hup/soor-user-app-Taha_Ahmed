import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/const/app_icons.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/features/chat/data/models/message_model.dart';

class ChatBubble extends StatelessWidget {
  final MessageModel messages;

  const ChatBubble({super.key, required this.messages});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: messages.isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
            width: double.infinity,
            height: 80.h,
            decoration: BoxDecoration(
              color: !messages.isMine
                  ? AppColors.sentMessageColor
                  : AppColors.recieveMessageColor,
              borderRadius: !messages.isMine
                  ? BorderRadius.only(
                      topRight: Radius.circular(16.r),
                      topLeft: Radius.circular(8.r),
                      bottomLeft: Radius.circular(8.r),
                    )
                  : BorderRadius.only(
                      topLeft: Radius.circular(16.r),
                      topRight: Radius.circular(8.r),
                      bottomRight: Radius.circular(8.r),
                    ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (messages.isMine)
                  Container(
                    width: 32.w,
                    height: 32.h,
                    decoration: BoxDecoration(
                      color: AppColors.recieveMessageColor,
                      borderRadius: BorderRadius.circular(32.r),
                    ),
                    child: SvgPicture.asset(
                      AppIcons.smalLogo,
                      color: Colors.white,
                    ),
                  )
                else
                  Container(
                    width: 32.w,
                    height: 32.h,
                    decoration: BoxDecoration(
                      color: AppColors.inputFillColor,
                      borderRadius: BorderRadius.circular(32.r),
                    ),
                    child: SvgPicture.asset(AppIcons.person),
                  ),
                SizedBox(width: 10.w),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        messages.senderName,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        messages.text,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 4.h),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                messages.time,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.appTextSecoundryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (messages.isMine) ...[
                SizedBox(width: 4.w),
                Icon(
                  Icons.done_all,
                  size: 12.sp,
                  color: AppColors.primaryColor,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
