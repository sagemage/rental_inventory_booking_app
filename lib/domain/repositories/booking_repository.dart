import 'package:dartz/dartz.dart';
import '../core/failure.dart';
import '../entities/booking.dart';

abstract class BookingRepository {
  Future<Either<Failure, Booking>> createBooking(Booking booking);
  Future<Either<Failure, Booking>> getBookingById(String bookingId);
  Future<Either<Failure, List<Booking>>> getBookingsForClient(String clientId);
  Future<Either<Failure, List<Booking>>> getBookingsForOwner(String ownerId);
  Future<Either<Failure, Booking>> updateBooking(Booking booking);
  Future<Either<Failure, void>> cancelBooking(String bookingId);
  Future<Either<Failure, void>> confirmBooking(String bookingId);
  Future<Either<Failure, void>> markBookingInProgress(String bookingId);
  Future<Either<Failure, void>> completeBooking(String bookingId);
}
