import '../data/app_data.dart';
import '../models/booking.dart';

class MyBookingsController {
  List<Booking> get bookings => AppData.bookings;
}
