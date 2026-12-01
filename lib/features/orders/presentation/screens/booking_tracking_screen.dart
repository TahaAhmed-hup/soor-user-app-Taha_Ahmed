import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/const/app_icons.dart';
import 'package:soor_user_app/core/enums/booking_status.dart';
import 'package:soor_user_app/core/models/booking_model.dart';
import 'package:soor_user_app/core/themes/colors/app_colors.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/core/widgets/basic_app_button.dart';
import 'package:soor_user_app/core/widgets/rate_bottom_sheet.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/booking_details_card.dart';
import 'package:soor_user_app/features/orders/presentation/widgets/extend_time_bottom_sheet.dart';

class BookingTrackingScreen extends StatefulWidget {
  final BookingModel booking;

  const BookingTrackingScreen({super.key, required this.booking});

  @override
  State<BookingTrackingScreen> createState() => _BookingTrackingScreenState();
}

class _BookingTrackingScreenState extends State<BookingTrackingScreen> {
  static const int _hourPrice = 25;

  int _extraHours = 0;

  BookingModel get booking => widget.booking;

  double get _basePrice =>
      double.tryParse(booking.price.replaceAll(',', '').trim()) ?? 0;

  double get _totalPrice => _basePrice + (_extraHours * _hourPrice);

  bool get _acceptedDone => true;

  bool get _arrivedDone =>
      widget.booking.status == BookingStatus.guardArrived ||
      widget.booking.status == BookingStatus.completed;

  bool get _completed => widget.booking.status == BookingStatus.completed;

  String _formatPrice(num price) {
    return price % 1 == 0 ? price.toInt().toString() : price.toStringAsFixed(2);
  }

  void _showExtendTimeSheet() async{
    final selectedHours = await showModalBottomSheet<int>(context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.appBarColor,
    builder: (context) => ExtendTimeBottomSheet(),
    );

    if(selectedHours != null && selectedHours >0){
      setState(() {
          _extraHours += selectedHours;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: BasicAppBar(titleText: widget.booking.bookingNumber),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BookingDetailsCard(),
                      SizedBox(height: 16.h),
                      _buildPaymentMethod(),
                      SizedBox(height: 16.h),
                      _buildPaymentSummary(),
                      SizedBox(height: 16.h),
                      _buildTrackingCard(),
                      SizedBox(height: 24.h),
                      _buildBottomButtons(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentMethod() {
    String paymentTitle = 'طريقة دفع أخرى';
    String paymentLogo = AppIcons.mada;

    switch (widget.booking.paymentMethod) {
      case 'apple':
        paymentTitle = 'ابل باى';
        paymentLogo = AppIcons.applePay;
        break;

      case 'mada':
        paymentTitle = 'مدى';
        paymentLogo = AppIcons.mada;
        break;
    }

    return _buildSectionContainer(
      title: 'طريقة الدفع',
      child: Row(
        children: [
          Text(paymentTitle, style: TextStyle(fontSize: 14.sp)),
          Spacer(),
          SvgPicture.asset(paymentLogo, width: 50.sp),
        ],
      ),
    );
  }

  Widget _buildPaymentSummary() {
    return _buildSectionContainer(
      title: 'ملخص الدفع',
      child: Column(
        children: [
          _buildPaymentRow('قيمة الخدمة', widget.booking.price),

          if (_extraHours > 0) ...[
            SizedBox(height: 10.h),
            _buildPaymentRow(
              'وقت اضافى للخدمة ($_extraHours ساعة)',
              '${_extraHours * _hourPrice} ${booking.currency}',
            ),
          ],
          SizedBox(height: 10.h),
          _buildPaymentRow(
            'الاجمالى',
            '${_formatPrice(_totalPrice)} ${booking.currency}',
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 14.sp)),
        Text(value, style: TextStyle(fontSize: 14.sp)),
      ],
    );
  }

  Widget _buildSectionContainer({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.appBarColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.inputFillColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 12.h),
          child,
        ],
      ),
    );
  }

  Widget _buildTrackingCard() {
    return _buildSectionContainer(
      title: 'حالة الحجز',
      child: Column(
        children: [
          _buildTrackingStep(
            title: 'قبول الحارس',
            subtitle: 'هنا يكتب الوصف',
            isDone: _acceptedDone,
            isLast: false,
          ),
          _buildTrackingStep(
            title: 'وصول الحارس',
            subtitle: 'هنا يكتب الوصف',
            isDone: _arrivedDone,
            isLast: false,
          ),
          _buildTrackingStep(
            title: 'تم الانتهاء',
            subtitle: 'هنا يكتب الوصف',
            isDone: _completed,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingStep({
    required String title,
    required String subtitle,
    required bool isDone,
    required bool isLast,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              isDone ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isDone
                  ? AppColors.primaryColor
                  : AppColors.appTextSecoundryColor,
              size: 22.sp,
            ),
            if (!isLast)
              Container(
                width: 2.w,
                height: 35.h,
                color: AppColors.inputFillColor,
              ),
          ],
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 14.sp)),
                SizedBox(height: 4.h),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: AppColors.appTextSecoundryColor,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomButtons() {
    if (_completed) {
      return BasicAppButton(onPressed: () {}, title: 'تقييم');
    }

    return Row(
      children: [
        Expanded(
          child: BasicAppButton(
            onPressed:_showExtendTimeSheet,
            title: 'مد وقت اضافي',
            backgroundColor: Colors.white,
            textColor: AppColors.primaryColor,
            borderColor: AppColors.primaryColor,
            fontSize: 19.sp,
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: BasicAppButton(
            onPressed: ()=> showRateBottomSheet(context),
            title: 'تقييم',
            isEnabled: false,
          ),
        ),
      ],
    );
  }
}
