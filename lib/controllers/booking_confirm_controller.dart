import 'package:flutter/material.dart';

import '../models/booking.dart';
import '../models/hotel.dart';
import '../utils.dart';

class BookingConfirmController {
  final HotelDetail detail;
  final Room room;

  BookingConfirmController({required this.detail, required this.room});

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final checkInController = TextEditingController();
  final checkOutController = TextEditingController();
  final checkInFocus = FocusNode();
  final checkOutFocus = FocusNode();

  int adults = 1;
  int children = 0;
  TravelType travelType = TravelType.sightseeing;
  PaymentMethod paymentMethod = PaymentMethod.cash;

  DateTime? checkInDate;
  DateTime? checkOutDate;

  /// Wires up focus listeners. [onDateReformatted] is called after a date
  /// field is parsed/reformatted so the caller can trigger a rebuild.
  void init({required VoidCallback onDateReformatted}) {
    checkInFocus.addListener(() {
      if (!checkInFocus.hasFocus) {
        _reformatDate(checkInController, isCheckIn: true);
        onDateReformatted();
      }
    });
    checkOutFocus.addListener(() {
      if (!checkOutFocus.hasFocus) {
        _reformatDate(checkOutController, isCheckIn: false);
        onDateReformatted();
      }
    });
  }

  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    checkInController.dispose();
    checkOutController.dispose();
    checkInFocus.dispose();
    checkOutFocus.dispose();
  }

  void _reformatDate(TextEditingController controller, {required bool isCheckIn}) {
    final parsed = parseFlexibleDate(controller.text);
    if (parsed != null) {
      controller.text = formatDate(parsed);
    }
    if (isCheckIn) {
      checkInDate = parsed;
    } else {
      checkOutDate = parsed;
    }
  }

  void setAdults(int value) => adults = value;

  void setChildren(int value) => children = value;

  void setTravelType(TravelType value) => travelType = value;

  void setPaymentMethod(PaymentMethod value) => paymentMethod = value;

  int get totalGuests => adults + children;

  int get roomsCount {
    final capacity = room.roomTotalNumberOfGuests;
    if (capacity <= 0) return 1;
    return (totalGuests / capacity).ceil().clamp(1, 999);
  }

  int get nights {
    if (checkInDate == null || checkOutDate == null) return 0;
    final diff = checkOutDate!.difference(checkInDate!).inDays;
    return diff > 0 ? diff : 0;
  }

  double get totalPrice {
    double price = room.roomPriceForOneNight * nights * roomsCount.toDouble();
    if (travelType == TravelType.business) price += 150;
    return price;
  }

  List<String> validate() {
    final errors = <String>[];
    final nameRegex = RegExp(r'^[A-Za-z]{1,15}$');

    if (!nameRegex.hasMatch(firstNameController.text.trim())) {
      errors.add('First Name은 알파벳 1~15자로 입력해주세요.');
    }
    if (!nameRegex.hasMatch(lastNameController.text.trim())) {
      errors.add('Last Name은 알파벳 1~15자로 입력해주세요.');
    }
    if (adults < 1 || adults > 5) {
      errors.add('Adults는 1~5명 사이로 입력해주세요.');
    }
    final maxChildren = adults * 2;
    if (children < 0 || children > maxChildren) {
      errors.add('Children은 0~$maxChildren명 사이로 입력해주세요. (성인 1인당 최대 2명)');
    }
    if (checkInDate == null) {
      errors.add('Check-in date를 올바른 형식으로 입력해주세요.');
    } else if (!isSameOrAfterToday(checkInDate!)) {
      errors.add('Check-in date는 오늘 이후 날짜만 가능합니다.');
    }
    if (checkOutDate == null) {
      errors.add('Check-out date를 올바른 형식으로 입력해주세요.');
    } else if (checkInDate != null && !checkOutDate!.isAfter(checkInDate!)) {
      errors.add('Check-out date는 Check-in date보다 최소 하루 이후여야 합니다.');
    }
    return errors;
  }

  Booking buildBooking() {
    return Booking(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      hotelName: detail.hotelName,
      checkInDate: checkInDate!,
      checkOutDate: checkOutDate!,
      adults: adults,
      children: children,
      rooms: roomsCount,
      roomType: room.roomType,
      travelType: travelType,
      paymentMethod: paymentMethod,
      totalPrice: totalPrice,
    );
  }
}
