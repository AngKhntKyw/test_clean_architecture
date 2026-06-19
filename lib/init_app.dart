import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_clean_architecture/features/auth/data/datasource/auth_remote_datasource_impl.dart';
import 'package:test_clean_architecture/features/auth/data/repository/auth_repository_impl.dart';
import 'package:test_clean_architecture/features/auth/domain/usecase/auth_usecase_impl.dart';
import 'package:test_clean_architecture/features/auth/presentation/provider/auth_provider.dart';
import 'package:test_clean_architecture/features/booking/date/datasource/booking_remote_datasource_impl.dart';
import 'package:test_clean_architecture/features/booking/date/repository/booking_repository_impl.dart';
import 'package:test_clean_architecture/features/booking/domain/usecase/booking_usecase_impl.dart';
import 'package:test_clean_architecture/features/booking/presentation/provider/booking_provider.dart';

MultiProvider initApp({
  required http.Client httpClient,
  required SharedPreferences sharedPreferences,
  required MaterialApp app,
}) {
  return MultiProvider(
    providers: [
      // Auth
      ChangeNotifierProvider<AuthProvider>(
        create: (_) {
          final remoteDatasourceImpl = AuthRemoteDatasourceImpl(
            client: httpClient,
            sharedPreferences: sharedPreferences,
          );

          final repositoryImpl = AuthRepositoryImpl(
            authRemoteDatasource: remoteDatasourceImpl,
          );

          final usecaseImpl = AuthUsecaseImpl(authRepository: repositoryImpl);

          return AuthProvider(authUsecase: usecaseImpl);
        },
      ),

      // Booking
      ChangeNotifierProvider<BookingProvider>(
        create: (_) {
          final bookingDatasourceImpl = BookingRemoteDatasourceImpl(
            client: httpClient,
          );
          final bookingRepositoryImpl = BookingRepositoryImpl(
            bookingRemoteDatasource: bookingDatasourceImpl,
          );
          final bookingUsecaseImpl = BookingUsecaseImpl(
            bookingRepository: bookingRepositoryImpl,
          );
          return BookingProvider(bookingUsecase: bookingUsecaseImpl);
        },
      ),
    ],
    child: app,
  );
}
