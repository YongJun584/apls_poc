import 'package:flutter/material.dart';

import '../controllers/booking_details_controller.dart';
import '../models/hotel.dart';
import '../utils.dart';
import 'booking_confirm_page.dart';

class BookingDetailsPage extends StatefulWidget {
  final int hotelId;

  const BookingDetailsPage({super.key, required this.hotelId});

  @override
  State<BookingDetailsPage> createState() => _BookingDetailsPageState();
}

class _BookingDetailsPageState extends State<BookingDetailsPage> {
  late final BookingDetailsController _controller;

  @override
  void initState() {
    super.initState();
    _controller = BookingDetailsController(widget.hotelId);
  }

  @override
  Widget build(BuildContext context) {
    final detail = _controller.detail;

    return Scaffold(
      backgroundColor: kWhite,
      appBar: AppBar(
        backgroundColor: kWhite,
        elevation: 0.5,
        foregroundColor: kBlack,
        title: const Text('Booking'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              _TabButton(
                label: 'Guest reviews',
                selected: _controller.tabIndex == 0,
                onTap: () => setState(() => _controller.selectTab(0)),
              ),
              _TabButton(
                label: 'Room selection',
                selected: _controller.tabIndex == 1,
                onTap: () => setState(() => _controller.selectTab(1)),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Text(
              detail.hotelName,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: _controller.tabIndex == 0
                ? _GuestReviewsTab(detail: detail)
                : _RoomSelectionTab(detail: detail),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? kRed : kLightGray,
                width: 2,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? kRed : kGray,
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}

class _GuestReviewsTab extends StatelessWidget {
  final HotelDetail detail;

  const _GuestReviewsTab({required this.detail});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Ratings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...detail.ratingsCategories.map(
            (category) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  SizedBox(
                    width: 110,
                    child: Text(category.name, style: const TextStyle(fontSize: 14)),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: category.score / 10,
                        minHeight: 6,
                        backgroundColor: kLightGray,
                        valueColor: const AlwaysStoppedAnimation(kBlack),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    category.score.toStringAsFixed(1),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          SizedBox(
            height: 190,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: detail.reviews.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final review = detail.reviews[index];
                return Container(
                  width: 220,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: kLightGray),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: kBlack,
                            child: Text(
                              review.username.isNotEmpty
                                  ? review.username[0].toUpperCase()
                                  : '?',
                              style: const TextStyle(color: kWhite, fontSize: 14),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  review.username,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  review.country,
                                  style: const TextStyle(color: kGray, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: Text(
                          review.reviewText,
                          style: const TextStyle(fontSize: 12),
                          overflow: TextOverflow.fade,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _RoomSelectionTab extends StatelessWidget {
  final HotelDetail detail;

  const _RoomSelectionTab({required this.detail});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        const Text('Rooms', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...detail.rooms.map(
          (room) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BookingConfirmPage(detail: detail, room: room),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: kLightGray),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            room.roomType,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Bed: ${room.roomBedType}   Total number of guests: ${room.roomTotalNumberOfGuests}',
                            style: const TextStyle(fontSize: 12, color: kGray),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            room.roomFeatures.join(', '),
                            style: const TextStyle(fontSize: 12, color: kGray),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '€ ${room.roomPriceForOneNight}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
