class Hotel {
  final int hotelId;
  final String hotelName;
  final double hotelRating;
  final double hotelToSkiDistance;
  final String hotelCoverImage;

  Hotel({
    required this.hotelId,
    required this.hotelName,
    required this.hotelRating,
    required this.hotelToSkiDistance,
    required this.hotelCoverImage,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      hotelId: json['hotel_id'] as int,
      hotelName: json['hotel_name'] as String,
      hotelRating: (json['hotel_rating'] as num).toDouble(),
      hotelToSkiDistance: (json['hotel_to_ski_distance'] as num).toDouble(),
      hotelCoverImage: json['hotel_cover_image'] as String,
    );
  }
}

class RatingCategory {
  final String name;
  final double score;

  RatingCategory({required this.name, required this.score});
}

class Review {
  final String username;
  final String country;
  final String reviewText;

  Review({
    required this.username,
    required this.country,
    required this.reviewText,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      username: json['username'] as String,
      country: json['country'] as String,
      reviewText: json['review_text'] as String,
    );
  }
}

class Room {
  final int roomId;
  final String roomType;
  final String roomBedType;
  final int roomTotalNumberOfGuests;
  final List<String> roomFeatures;
  final int roomPriceForOneNight;

  Room({
    required this.roomId,
    required this.roomType,
    required this.roomBedType,
    required this.roomTotalNumberOfGuests,
    required this.roomFeatures,
    required this.roomPriceForOneNight,
  });

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(
      roomId: json['room_id'] as int,
      roomType: json['room_type'] as String,
      roomBedType: json['room_bed_type'] as String,
      roomTotalNumberOfGuests: json['room_total_number_of_guests'] as int,
      roomFeatures: (json['room_features'] as List).cast<String>(),
      roomPriceForOneNight: json['room_price_for_one_night'] as int,
    );
  }
}

class HotelDetail {
  final int hotelId;
  final String hotelName;
  final List<RatingCategory> ratingsCategories;
  final List<Review> reviews;
  final List<Room> rooms;

  HotelDetail({
    required this.hotelId,
    required this.hotelName,
    required this.ratingsCategories,
    required this.reviews,
    required this.rooms,
  });

  factory HotelDetail.fromJson(Map<String, dynamic> json) {
    final guestReviews = json['guest_reviews'] as Map<String, dynamic>;
    final ratingsCategoriesJson = guestReviews['ratings_categories'] as List;
    final reviewsJson = guestReviews['reviews_objects'] as List;
    final roomsJson = json['rooms'] as List;

    return HotelDetail(
      hotelId: json['hotel_id'] as int,
      hotelName: json['hotel_name'] as String,
      ratingsCategories: ratingsCategoriesJson.map((entry) {
        final map = entry as Map<String, dynamic>;
        final name = map.keys.first;
        return RatingCategory(name: name, score: (map[name] as num).toDouble());
      }).toList(),
      reviews: reviewsJson
          .map((e) => Review.fromJson(e as Map<String, dynamic>))
          .toList(),
      rooms: roomsJson
          .map((e) => Room.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
