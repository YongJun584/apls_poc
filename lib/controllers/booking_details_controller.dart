import '../data/app_data.dart';
import '../models/hotel.dart';

class BookingDetailsController {
  final int hotelId;

  BookingDetailsController(this.hotelId);

  HotelDetail get detail => appData.hotelDetails[hotelId]!;
}
