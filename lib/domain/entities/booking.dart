import 'package:equatable/equatable.dart';

enum BookingStatus { pending, confirmed, inProgress, completed, cancelled }

class BookingItem extends Equatable {
  final String itemId;
  final String itemName;
  final int quantity;
  final double pricePerDay;

  const BookingItem({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.pricePerDay,
  });

  @override
  List<Object?> get props => [itemId, itemName, quantity, pricePerDay];
}

class Booking extends Equatable {
  final String id;
  final String clientId;
  final String ownerId;
  final List<BookingItem> items;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;
  final double partialPayment;
  final BookingStatus status;
  final String? notes;
  final String deliveryAddress;
  final DateTime createdAt;

  const Booking({
    required this.id,
    required this.clientId,
    required this.ownerId,
    required this.items,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    this.partialPayment = 0,
    this.status = BookingStatus.pending,
    this.notes,
    required this.deliveryAddress,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        clientId,
        ownerId,
        items,
        startDate,
        endDate,
        totalPrice,
        partialPayment,
        status,
        notes,
        deliveryAddress,
        createdAt,
      ];
}
