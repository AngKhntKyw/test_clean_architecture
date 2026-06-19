import 'package:flutter/material.dart';
import 'package:test_clean_architecture/features/booking/date/model/booking.dart';
import 'package:test_clean_architecture/features/booking/domain/usecase/booking_usecase.dart';

class BookingProvider extends ChangeNotifier {
  final BookingUsecase bookingUsecase;
  BookingProvider({required this.bookingUsecase});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  //
  Future<List<Booking>> getBookings() async {
    try {
      return await bookingUsecase.getBookings();
    } catch (e) {
      throw Exception('Failed to fetch bookings: $e');
    }
  }

  Future<bool> addBooking({required Booking booking}) async {
    _isLoading = true;
    notifyListeners();

    try {
      //

      final data = await bookingUsecase.addBooking(bookingData: booking);
      _isLoading = false;

      notifyListeners();
      return data;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();

      throw Exception('Failed to fetch bookings: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
