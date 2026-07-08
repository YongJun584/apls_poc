import '../data/app_data.dart';
import '../models/hotel.dart';

class BookingDetailsController {
  final int hotelId;
  int tabIndex = 0;

  BookingDetailsController(this.hotelId);

  HotelDetail get detail => AppData.hotelDetails[hotelId]!;

  void selectTab(int index) {
    tabIndex = index;
  }
}
