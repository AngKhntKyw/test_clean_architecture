import 'package:test_clean_architecture/features/booking/date/model/booking.dart';

abstract interface class BookingRepository {
  Future<List<Booking>> getBookings();
  Future<bool> addBooking({required Booking bookingData});
}
