import 'package:test_clean_architecture/features/booking/date/model/booking.dart';

abstract interface class BookingRemoteDatasource {
  Future<List<Booking>> getBookings();
  Future<bool> addBooking({required Booking bookingData});
}
