import '../data/app_data.dart';
import '../models/booking.dart';

final myBookingsController = MyBookingsController();

class MyBookingsController {
  List<Booking> get bookings => appData.bookings;
}
