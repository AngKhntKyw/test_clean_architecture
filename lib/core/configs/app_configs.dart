class AppConfigs {
  AppConfigs._();

  // Auth

  static const String baseUrl = 'https://api.example.com';

  static const String loginEndpoint = '$baseUrl/login';
  static const String registerEndpoint = '$baseUrl/register';

  // Booking
  static const String getBookingById = '$baseUrl/booking';
}
