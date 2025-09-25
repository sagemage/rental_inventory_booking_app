import 'package:equatable/equatable.dart';

class InventoryItem extends Equatable {
  final String id;
  final String name;
  final String description;
  final double pricePerDay;
  final int totalQuantity;
  final List<String> photos;
  final Map<String, int>? availabilityByDate;

  const InventoryItem({
    required this.id,
    required this.name,
    required this.description,
    required this.pricePerDay,
    required this.totalQuantity,
    this.photos = const [],
    this.availabilityByDate,
  });

  @override
  List<Object?> get props =>
      [id, name, description, pricePerDay, totalQuantity, photos, availabilityByDate];
}
