import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/const/app_icons.dart';
import 'package:soor_user_app/core/enums/booking_status.dart';
import 'package:soor_user_app/core/models/booking_model.dart';
import 'package:soor_user_app/core/routes/app_routes.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/core/widgets/basic_app_button.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/booking_details_card.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/location_summary_container.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool _acceptTerms = true;
  String _selectedPayment = 'visa';

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: BasicAppBar(titleText: 'مراجعه التفاصيل'),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LocationSummaryContainer(
                        address: 'الرياض، المملكة العربية السعودية',
                        onEdit: () {},
                      ),
                      SizedBox(height: 16.h),
                      BookingDetailsCard(),
                      SizedBox(height: 16.h),
                      _buildPaymentMethods(),
                      SizedBox(height: 16.h),
                      _buildPaymentSummary(),
                    ],
                  ),
                ),
              ),
              _buildBottomSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentMethods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'طرق الدفع',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12.h),

        _buildPaymentOption(id: 'visa', title: 'فيزا', logo: AppIcons.visa),
        SizedBox(height: 8.h),
        _buildPaymentOption(
          id: 'apple',
          title: 'آبل باى',
          logo: AppIcons.applePay,
        ),
        SizedBox(height: 8.h),
        _buildPaymentOption(id: 'mada', title: 'مدي', logo: AppIcons.mada),
      ],
    );
  }

  Widget _buildPaymentOption({
    required String id,
    required String title,
    required String logo,
  }) {
    final isSelected = _selectedPayment == id;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPayment = id;
        });
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFFC89100) : AppColors.appBarColor,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : AppColors.inputFillColor,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle : Icons.circle_outlined,
              color: isSelected
                  ? Color(0xFF005875)
                  : AppColors.appTextSecoundryColor,
              size: 20.sp,
            ),
            SizedBox(width: 8.w),
            Text(
              title,
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
            ),
            Spacer(),
            SvgPicture.asset(logo, width: 55.sp),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSummary() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: AppColors.appBarColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.inputFillColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ملخص الدفع',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12.h),

          _buildSummaryRow('قيمة الطلب', '1500 ريال'),
          SizedBox(height: 10.h),
          _buildSummaryRow('رسوم الخدمة', '50 ريال'),
          SizedBox(height: 10.h),
          _buildSummaryRow('الاجمالي', '1550 ريال', isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String title, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w400,
            color: isTotal
                ? AppColors.primaryColor
                : AppColors.appTextSecoundryColor,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w400,
            color: isTotal
                ? AppColors.primaryColor
                : AppColors.appTextSecoundryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      color: AppColors.appBarColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Checkbox(
                value: _acceptTerms,
                activeColor: AppColors.primaryColor,
                onChanged: (value) {
                  setState(() {
                    _acceptTerms = value ?? false;
                  });
                },
              ),
              SizedBox(width: 8.w),
              Text('اوافق على', style: TextStyle(fontSize: 14.sp)),
              TextButton(
                onPressed: () => context.push(AppRoutes.policy),
                child: Text(
                  'الشروط و الاحكام',
                  style: TextStyle(fontSize: 14.sp, color: Color(0xff2D9EC4)),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          BasicAppButton(
            onPressed: _acceptTerms
                ? () {
                    final booking = BookingModel(
                      bookingNumber: '#123456',
                      status: BookingStatus.guardAccepted,
                      time: '26/10/2026 3:00pm',
                      price: '1540',
                      currency: 'ريال',
                      paymentMethod: _selectedPayment,
                    );
                    context.go(AppRoutes.checkOutDone, extra: booking);
                  }
                : null,
            title: 'الدفع',
          ),
        ],
      ),
    );
  }
}
