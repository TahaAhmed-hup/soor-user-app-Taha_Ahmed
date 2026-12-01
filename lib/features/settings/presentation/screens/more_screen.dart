import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/const/app_icons.dart';
import 'package:soor_user_app/core/routes/app_routes.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/features/settings/presentation/widgets/menu_item.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(titleText: 'المزيد', hideBack: true),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 16.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              onTap: () {
                context.push(AppRoutes.account);
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Color(0xFF00394C),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20.r,
                      backgroundColor: Colors.white24,
                      child: SvgPicture.asset(AppIcons.person, width: 20.sp),
                    ),
                    SizedBox(width: 8.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'كريم خليل السيد',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          '01555078137',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14.sp,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                     SvgPicture.asset(AppIcons.edit, width: 18.sp),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24.h),
            MenuItem(
              icon: AppIcons.globalBall,
              title: 'تغيير اللغة',
              trailing: 'English',
              onTap: () {},
            ),
            MenuItem(icon: AppIcons.message, title: 'المحادثات', onTap: () {
              context.push(AppRoutes.allChats);
            }),
            MenuItem(
              icon: AppIcons.info,
              title: 'الشروط و الاحكام',

              onTap: () {
                context.push(AppRoutes.policy);
              },
            ),
            MenuItem(
              icon: AppIcons.logOut,
              title: 'تسجيل خروج',
              onTap: () {
                context.go(AppRoutes.login);
              },
            ),
          ],
        ),
      ),
    );
  }
}
