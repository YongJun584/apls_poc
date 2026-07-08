import 'package:flutter/material.dart';

import '../controllers/home_controller.dart';
import '../models/hotel.dart';
import '../utils.dart';
import '../widgets/star_rating_bar.dart';
import 'booking_details_page.dart';
import 'my_bookings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController _controller = HomeController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openHotel(Hotel hotel) {
    if (!_controller.isBookable(hotel.hotelId)) return;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => BookingDetailsPage(hotelId: hotel.hotelId)),
    );
  }

  void _openMyBookings() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const MyBookingsPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hotels = _controller.filteredHotels;

    return Scaffold(
      backgroundColor: kWhite,
      appBar: AppBar(
        backgroundColor: kWhite,
        elevation: 0.5,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const Text(
              "The Alps' Hotel",
              style: TextStyle(
                color: kBlack,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            Image.asset(
              'media-files/image/icon/france_national_flag.png',
              width: 22,
              height: 22,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_outlined, color: kBlack),
            tooltip: 'My Bookings',
            onPressed: _openMyBookings,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onChanged: (value) => setState(() => _controller.updateQuery(value)),
              onSubmitted: (value) => setState(() => _controller.updateQuery(value)),
              decoration: InputDecoration(
                hintText: 'Search a hotel name',
                prefixIcon: const Icon(Icons.search, color: kGray),
                filled: true,
                fillColor: kLightGray.withValues(alpha: 0.3),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: hotels.isEmpty
                ? const Center(
                    child: Text(
                      '검색 결과가 없습니다.',
                      style: TextStyle(color: kGray),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    itemCount: hotels.length,
                    separatorBuilder: (context, index) => const Divider(height: 24),
                    itemBuilder: (context, index) {
                      final hotel = hotels[index];
                      return _HotelListItem(
                        hotel: hotel,
                        isBookable: _controller.isBookable(hotel.hotelId),
                        onBookTap: () => _openHotel(hotel),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _HotelListItem extends StatelessWidget {
  final Hotel hotel;
  final bool isBookable;
  final VoidCallback onBookTap;

  const _HotelListItem({
    required this.hotel,
    required this.isBookable,
    required this.onBookTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'media-files/image/${hotel.hotelCoverImage}',
            width: 90,
            height: 90,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                hotel.hotelName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    hotel.hotelRating.toStringAsFixed(1),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(width: 4),
                  StarRatingBar(rating: hotel.hotelRating),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "${hotel.hotelToSkiDistance} km from Alps' ski lift",
                style: const TextStyle(color: kGray, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          height: 90,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: ElevatedButton(
              onPressed: onBookTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: isBookable ? kBlack : kLightGray,
                foregroundColor: isBookable ? kWhite : kGray,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              child: const Text('Book it'),
            ),
          ),
        ),
      ],
    );
  }
}
