import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/routes/app_routes.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/core/widgets/custom_booking_card.dart';
import 'package:soor_user_app/core/widgets/rate_bottom_sheet.dart';
import 'package:soor_user_app/features/home/data/mock_data.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(titleText: 'الحجوزات', hideBack: true),
      body: MockData.bookings.isEmpty
          ? Center(
              child: Text(
                'لا توجد حجوزات حاليا',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
            )
          : ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
              itemCount: MockData.bookings.length,
              separatorBuilder: (context, index) {
                return SizedBox(height: 8.h);
              },
              itemBuilder: (context, index) {
                return CustomBookingCard(
                  booking: MockData.bookings[index],
                  onTap: (){
                    context.push(
                      AppRoutes.bookingTracking,
                      extra: MockData.bookings[index]
                    );
                  },
                  onReview: ()=>showRateBottomSheet(context),
                );
              },
            ),
    );
  }
}
