import 'package:test_clean_architecture/features/booking/date/model/booking.dart';
import 'package:test_clean_architecture/features/booking/domain/repository/booking_repository.dart';
import 'package:test_clean_architecture/features/booking/domain/usecase/booking_usecase.dart';

class BookingUsecaseImpl implements BookingUsecase {
  final BookingRepository bookingRepository;

  BookingUsecaseImpl({required this.bookingRepository});

  @override
  Future<List<Booking>> getBookings() async {
    return await bookingRepository.getBookings();
  }

  @override
  Future<bool> addBooking({required Booking bookingData}) async {
    return await bookingRepository.addBooking(bookingData: bookingData);
  }
}
