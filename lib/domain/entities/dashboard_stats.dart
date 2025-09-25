import 'package:equatable/equatable.dart';

class DashboardStats extends Equatable {
  final int todaysBookings;
  final int upcomingBookings;
  final int itemsOut;
  final int itemsAvailable;

  const DashboardStats({
    required this.todaysBookings,
    required this.upcomingBookings,
    required this.itemsOut,
    required this.itemsAvailable,
  });

  @override
  List<Object?> get props => [todaysBookings, upcomingBookings, itemsOut, itemsAvailable];
}
