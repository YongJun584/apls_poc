enum TravelType { sightseeing, business }

enum PaymentMethod { cash, creditCard, ePay }

class Booking {
  final String firstName;
  final String lastName;
  final String hotelName;
  final DateTime checkInDate;
  final DateTime checkOutDate;
  final int adults;
  final int children;
  final int rooms;
  final String roomType;
  final TravelType travelType;
  final PaymentMethod paymentMethod;
  final double totalPrice;

  Booking({
    required this.firstName,
    required this.lastName,
    required this.hotelName,
    required this.checkInDate,
    required this.checkOutDate,
    required this.adults,
    required this.children,
    required this.rooms,
    required this.roomType,
    required this.travelType,
    required this.paymentMethod,
    required this.totalPrice,
  });

  String get travelTypeLabel =>
      travelType == TravelType.sightseeing ? 'For sightseeing' : 'For business';

  String get paymentMethodLabel {
    switch (paymentMethod) {
      case PaymentMethod.cash:
        return 'Pay with cash';
      case PaymentMethod.creditCard:
        return 'Pay with credit card';
      case PaymentMethod.ePay:
        return 'Pay with E-Pay';
    }
  }
}
