import 'package:flutter/material.dart';

import '../controllers/my_bookings_controller.dart';
import '../models/booking.dart';
import '../utils.dart';

class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MyBookingsController();
    final bookings = controller.bookings;

    return Scaffold(
      backgroundColor: kWhite,
      appBar: AppBar(
        backgroundColor: kWhite,
        elevation: 0.5,
        foregroundColor: kBlack,
        title: const Text('My Bookings'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'List of my bookings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: bookings.isEmpty
                ? const Center(
                    child: Text('예약 내역이 없습니다.', style: TextStyle(color: kGray)),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    itemCount: bookings.length,
                    separatorBuilder: (context, index) => const Divider(height: 20),
                    itemBuilder: (context, index) {
                      final booking = bookings[index];
                      return _BookingListItem(index: index + 1, booking: booking);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _BookingListItem extends StatelessWidget {
  final int index;
  final Booking booking;

  const _BookingListItem({required this.index, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 24,
          child: Text(
            '$index',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${booking.firstName} ${booking.lastName}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(booking.hotelName, style: const TextStyle(fontSize: 13)),
              Text(
                '${formatDate(booking.checkInDate)} to ${formatDate(booking.checkOutDate)}',
                style: const TextStyle(fontSize: 12, color: kGray),
              ),
              Text(
                '${booking.adults} Adults, ${booking.children} Children, ${booking.rooms} Room',
                style: const TextStyle(fontSize: 12, color: kGray),
              ),
              Text(
                '${booking.travelTypeLabel}   ${booking.paymentMethodLabel}',
                style: const TextStyle(fontSize: 12, color: kGray),
              ),
            ],
          ),
        ),
        Text(
          '€ ${booking.totalPrice.toStringAsFixed(0)}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}
