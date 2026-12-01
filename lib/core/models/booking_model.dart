import 'package:soor_user_app/core/enums/booking_status.dart';

class BookingModel {
  final String bookingNumber;
  final BookingStatus status;
  final String time;
  final String price;
  final String currency;
  final String paymentMethod;

  const BookingModel({
    required this.bookingNumber,
    required this.status,
    required this.time,
    required this.price,
    required this.currency, 
     this.paymentMethod = 'visa',
  });
}
