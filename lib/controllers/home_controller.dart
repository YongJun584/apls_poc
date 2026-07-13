import '../data/app_data.dart';
import '../models/hotel.dart';

final homeController = HomeController();

class HomeController {
  String query = '';

  List<Hotel> get filteredHotels {
    if (query.trim().isEmpty) return appData.hotels;
    final lowerQuery = query.trim().toLowerCase();
    return appData.hotels
        .where((hotel) => hotel.hotelName.toLowerCase().contains(lowerQuery))
        .toList();
  }

  void updateQuery(String value) {
    query = value;
  }

  bool isBookable(int hotelId) => appData.bookableHotelIds.contains(hotelId);
}
