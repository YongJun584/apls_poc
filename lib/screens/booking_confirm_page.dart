import 'package:flutter/material.dart';

import '../controllers/booking_confirm_controller.dart';
import '../data/app_data.dart';
import '../models/booking.dart';
import '../models/hotel.dart';
import '../utils.dart';
import 'my_bookings_page.dart';

class BookingConfirmPage extends StatefulWidget {
  final HotelDetail detail;
  final Room room;

  const BookingConfirmPage({super.key, required this.detail, required this.room});

  @override
  State<BookingConfirmPage> createState() => _BookingConfirmPageState();
}

class _BookingConfirmPageState extends State<BookingConfirmPage> {
  late final BookingConfirmController _controller;

  @override
  void initState() {
    super.initState();
    _controller = BookingConfirmController(detail: widget.detail, room: widget.room);
    _controller.init(onDateReformatted: () => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onBookNow() async {
    final errors = _controller.validate();
    if (errors.isNotEmpty) {
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('입력 내용을 확인해주세요'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: errors.map((e) => Text('• $e')).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Are you going to book this room?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Yes'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    AppData.bookings.add(_controller.buildBooking());
    updateScreen();

    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const MyBookingsPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      appBar: AppBar(
        backgroundColor: kWhite,
        elevation: 0.5,
        foregroundColor: kBlack,
        title: const Text('Booking Confirm'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'You are going to reserve:',
            style: TextStyle(color: kGray, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Text(
            widget.detail.hotelName,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: kLightGray),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.room.roomType,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                        'Bed: ${widget.room.roomBedType}   Total number of guests: ${widget.room.roomTotalNumberOfGuests}',
                        style: const TextStyle(fontSize: 12, color: kGray),
                      ),
                    ],
                  ),
                ),
                Text('€ ${widget.room.roomPriceForOneNight}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Form', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _LabeledField(
                  label: 'First Name',
                  child: TextField(
                    controller: _controller.firstNameController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(hintText: 'First Name'),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _LabeledField(
                  label: 'Last Name',
                  child: TextField(
                    controller: _controller.lastNameController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(hintText: 'Last Name'),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _LabeledField(
                  label: 'Check-in date',
                  child: TextField(
                    controller: _controller.checkInController,
                    focusNode: _controller.checkInFocus,
                    decoration: const InputDecoration(hintText: 'e.g. Sep 10 2024'),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _LabeledField(
                  label: 'Check-out date',
                  child: TextField(
                    controller: _controller.checkOutController,
                    focusNode: _controller.checkOutFocus,
                    decoration: const InputDecoration(hintText: 'e.g. Sep 15 2024'),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(widget.room.roomType, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _LabeledField(
                  label: 'Adults',
                  child: _Stepper(
                    value: _controller.adults,
                    min: 1,
                    max: 5,
                    onChanged: (v) => setState(() => _controller.setAdults(v)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _LabeledField(
                  label: 'Children',
                  child: _Stepper(
                    value: _controller.children,
                    min: 0,
                    max: _controller.adults * 2,
                    onChanged: (v) => setState(() => _controller.setChildren(v)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _LabeledField(
                  label: 'Room',
                  child: Text(
                    '${_controller.roomsCount}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Travel for business?', style: TextStyle(fontWeight: FontWeight.bold)),
          RadioListTile<TravelType>(
            contentPadding: EdgeInsets.zero,
            dense: true,
            value: TravelType.sightseeing,
            groupValue: _controller.travelType,
            onChanged: (v) => setState(() => _controller.setTravelType(v!)),
            title: const Text('For sightseeing'),
          ),
          RadioListTile<TravelType>(
            contentPadding: EdgeInsets.zero,
            dense: true,
            value: TravelType.business,
            groupValue: _controller.travelType,
            onChanged: (v) => setState(() => _controller.setTravelType(v!)),
            title: const Text('+ €150 For business with a meeting room'),
          ),
          const SizedBox(height: 12),
          const Text('Which way to pay?', style: TextStyle(fontWeight: FontWeight.bold)),
          Row(
            children: [
              _PaymentRadio(
                label: 'Cash',
                value: PaymentMethod.cash,
                groupValue: _controller.paymentMethod,
                onChanged: (v) => setState(() => _controller.setPaymentMethod(v!)),
              ),
              _PaymentRadio(
                label: 'Credit card',
                value: PaymentMethod.creditCard,
                groupValue: _controller.paymentMethod,
                onChanged: (v) => setState(() => _controller.setPaymentMethod(v!)),
              ),
              _PaymentRadio(
                label: 'E-Pay',
                value: PaymentMethod.ePay,
                groupValue: _controller.paymentMethod,
                onChanged: (v) => setState(() => _controller.setPaymentMethod(v!)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '€ ${_controller.totalPrice.toStringAsFixed(0)}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _onBookNow,
              style: ElevatedButton.styleFrom(
                backgroundColor: kBlack,
                foregroundColor: kWhite,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              child: const Text('Book now'),
            ),
          ),
        ],
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  final String label;
  final Widget child;

  const _LabeledField({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: kGray)),
        const SizedBox(height: 4),
        child,
      ],
    );
  }
}

class _Stepper extends StatelessWidget {
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  const _Stepper({
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const Icon(Icons.remove_circle_outline, size: 20),
          onPressed: value > min ? () => onChanged(value - 1) : null,
        ),
        Text('$value', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const Icon(Icons.add_circle_outline, size: 20),
          onPressed: value < max ? () => onChanged(value + 1) : null,
        ),
      ],
    );
  }
}

class _PaymentRadio extends StatelessWidget {
  final String label;
  final PaymentMethod value;
  final PaymentMethod groupValue;
  final ValueChanged<PaymentMethod?> onChanged;

  const _PaymentRadio({
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () => onChanged(value),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Radio<PaymentMethod>(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
            ),
            Text(label),
          ],
        ),
      ),
    );
  }
}
