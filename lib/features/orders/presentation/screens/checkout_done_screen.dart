import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/const/app_images.dart';
import 'package:soor_user_app/core/models/booking_model.dart';
import 'package:soor_user_app/core/routes/app_routes.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/core/widgets/basic_app_button.dart';

class CheckoutDoneScreen extends StatelessWidget {
  final BookingModel booking;

  const CheckoutDoneScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 187.h,
                        width: double.infinity,
                        child: Image.asset(
                          AppImages.checkout,
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(height: 40.h),
                      Text(
                        'تم بنجاح',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 24.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'تم حجز طلبك بنجاح',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.appTextSecoundryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  BasicAppButton(
                    onPressed: () {
                      context.push(
                        AppRoutes.bookingTracking,
                        extra: booking
                      );
                    },
                    title: 'متابعه الطلب',
                    width: 163,
                  ),
                  SizedBox(width: 16.w),
                  BasicAppButton(
                    onPressed: ()=>context.go(AppRoutes.home),
                    title: 'الى الرئيسية',
                    width: 163,
                    backgroundColor: Colors.transparent,
                    borderColor: AppColors.primaryColor,
                    textColor: AppColors.primaryColor,
                  ),
                ],
              ),
              SizedBox(height: 12.h),
            ],
          ),
        ),
      ),
    );
  }
}
