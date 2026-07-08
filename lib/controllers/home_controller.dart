import '../data/app_data.dart';
import '../models/hotel.dart';

class HomeController {
  String query = '';

  List<Hotel> get filteredHotels {
    if (query.trim().isEmpty) return AppData.hotels;
    final lowerQuery = query.trim().toLowerCase();
    return AppData.hotels
        .where((hotel) => hotel.hotelName.toLowerCase().contains(lowerQuery))
        .toList();
  }

  void updateQuery(String value) {
    query = value;
  }

  bool isBookable(int hotelId) => AppData.bookableHotelIds.contains(hotelId);
}
