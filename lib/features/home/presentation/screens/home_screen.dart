import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_user_app/core/const/app_icons.dart';
import 'package:soor_user_app/core/routes/app_routes.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/core/widgets/rate_bottom_sheet.dart';
import 'package:soor_user_app/features/auth/presentation/widgets/app_header.dart';
import 'package:soor_user_app/features/home/data/mock_data.dart';
import 'package:soor_user_app/core/widgets/custom_booking_card.dart';
import 'package:soor_user_app/features/home/presentation/widgets/custom_offer_banner.dart';
import 'package:soor_user_app/features/home/presentation/widgets/customer_review_card.dart';
import 'package:soor_user_app/features/home/presentation/widgets/section_header.dart';
import 'package:soor_user_app/features/home/presentation/widgets/service_circle.dart';
import 'package:soor_user_app/features/notifications/data/mock_notifications.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(
        centerTitle: false,
        title: Padding(
          padding: EdgeInsets.only(right: 16.w),
          child: AppHeader(),
        ),
        hideBack: true,
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.inputFillColor,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: IconButton(
                onPressed: () {
                  context.push(AppRoutes.notifications);
                },
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SvgPicture.asset(AppIcons.notification, width: 20.w),
                    if (MockNotifications.notifications.any(
                      (notification) => notification.isUnread,
                    ))
                      Positioned(
                        top: -3.h,
                        right: -3.h,
                        child: Container(
                          width: 8.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomOfferBanner(offers: MockData.offers),
                SizedBox(height: 16.h),
                Column(
                  children: [
                    SectionHeader(
                      title: 'الخدمات',
                      onSeemore: () {
                        context.go(AppRoutes.service);
                      },
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ...MockData.services.map(
                          (service) => Padding(
                            padding: EdgeInsets.only(left: 16.w),
                            child: ServiceCircle(
                              service: service,
                              onTap: service.name == 'طلب فرد'
                                  ? () => context.push(AppRoutes.chooseLocation)
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                Column(
                  children: [
                    SectionHeader(title: 'الحجز الحالى'),
                    SizedBox(height: 12.h),
                    CustomBookingCard(
                      booking: MockData.bookings[2],
                      onReview: () => showRateBottomSheet(context),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(title: 'اراء عملائنا'),

                    SizedBox(height: 12.h),

                    ...MockData.reviews.map(
                      (review) => Padding(
                        padding: EdgeInsets.only(bottom: 8.h),
                        child: CustomerReviewCard(review: review),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
