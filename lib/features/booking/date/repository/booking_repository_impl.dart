import 'package:test_clean_architecture/features/booking/date/datasource/booking_remote_datasource.dart';
import 'package:test_clean_architecture/features/booking/date/model/booking.dart';
import 'package:test_clean_architecture/features/booking/domain/repository/booking_repository.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDatasource bookingRemoteDatasource;

  BookingRepositoryImpl({required this.bookingRemoteDatasource});

  @override
  Future<List<Booking>> getBookings() async {
    return await bookingRemoteDatasource.getBookings();
  }

  @override
  Future<bool> addBooking({required Booking bookingData}) async {
    return await bookingRemoteDatasource.addBooking(bookingData: bookingData);
  }
}
