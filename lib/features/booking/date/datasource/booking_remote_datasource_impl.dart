import 'package:http/http.dart' as http;
import 'package:test_clean_architecture/core/error/exceptions.dart';
import 'package:test_clean_architecture/features/booking/date/datasource/booking_remote_datasource.dart';
import 'package:test_clean_architecture/features/booking/date/model/booking.dart';

class BookingRemoteDatasourceImpl implements BookingRemoteDatasource {
  final http.Client client;

  BookingRemoteDatasourceImpl({required this.client});

  @override
  Future<List<Booking>> getBookings() async {
    try {
      final response = await client.get(
        Uri.parse('https://api.example.com/bookings'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        // final Map<String, dynamic> jsonMap =
        //     jsonDecode(response.body) as Map<String, dynamic>;

        return [];
      } else {
        throw ServerException(
          'Server returned status code ${response.statusCode}',
        );
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<bool> addBooking({required Booking bookingData}) async {
    try {
      final response = await client.post(
        Uri.parse('https://api.example.com/bookings'),
        headers: {'Content-Type': 'application/json'},
        body: bookingData.toJson(),
      );

      if (response.statusCode == 200) {
        // final Map<String, dynamic> jsonMap =
        //     jsonDecode(response.body) as Map<String, dynamic>;

        return true;
      } else {
        throw ServerException(
          'Server returned status code ${response.statusCode}',
        );
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
