import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/booking.dart';
import '../models/hotel.dart';

final appData = AppData();

class AppData {
  List<Hotel> hotels = [];
  final Map<int, HotelDetail> hotelDetails = {};
  final List<Booking> bookings = [];

  /// Hotels with a Booking Details page implemented.
  final List<int> bookableHotelIds = [1000, 1008];

  Future<void> load() async {
    final hotelsRaw = await rootBundle.loadString('media-files/data/hotels.json');
    final hotelsJson = jsonDecode(hotelsRaw) as List;
    hotels = hotelsJson
        .map((e) => Hotel.fromJson(e as Map<String, dynamic>))
        .toList();

    for (final id in bookableHotelIds) {
      final detailRaw = await rootBundle.loadString(
        'media-files/data/hotels_details.$id.json',
      );
      hotelDetails[id] = HotelDetail.fromJson(
        jsonDecode(detailRaw) as Map<String, dynamic>,
      );
    }
  }
}
