import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_clean_architecture/core/theme/dark_theme.dart';
import 'package:test_clean_architecture/core/theme/light_theme.dart';
import 'package:test_clean_architecture/features/auth/presentation/pages/login_page.dart';
import 'package:test_clean_architecture/init_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();
  final httpClient = http.Client();

  runApp(MyApp(sharedPreferences: sharedPreferences, httpClient: httpClient));
}

class MyApp extends StatelessWidget {
  final SharedPreferences sharedPreferences;
  final http.Client httpClient;

  const MyApp({
    super.key,
    required this.sharedPreferences,
    required this.httpClient,
  });

  @override
  Widget build(BuildContext context) {
    return initApp(
      httpClient: httpClient,
      sharedPreferences: sharedPreferences,
      app: MaterialApp(
        title: 'Test Clean Architecture',
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        home: const LoginPage(),
      ),
    );

    // return MultiProvider(
    //   providers: [
    //     // Auth
    //     ChangeNotifierProvider<AuthProvider>(
    //       create: (_) {
    //         final remoteDatasourceImpl = AuthRemoteDatasourceImpl(
    //           client: httpClient,
    //           sharedPreferences: sharedPreferences,
    //         );

    //         final repositoryImpl = AuthRepositoryImpl(
    //           authRemoteDatasource: remoteDatasourceImpl,
    //         );

    //         final usecaseImpl = AuthUsecaseImpl(authRepository: repositoryImpl);

    //         return AuthProvider(authUsecase: usecaseImpl);
    //       },
    //     ),

    //     // Booking
    //     ChangeNotifierProvider<BookingProvider>(
    //       create: (_) {
    //         final bookingDatasourceImpl = BookingRemoteDatasourceImpl(
    //           client: httpClient,
    //         );
    //         final bookingRepositoryImpl = BookingRepositoryImpl(
    //           bookingRemoteDatasource: bookingDatasourceImpl,
    //         );
    //         final bookingUsecaseImpl = BookingUsecaseImpl(
    //           bookingRepository: bookingRepositoryImpl,
    //         );
    //         return BookingProvider(bookingUsecase: bookingUsecaseImpl);
    //       },
    //     ),

    //     //
    //   ],
    //   child: MaterialApp(
    //     title: 'Test Clean Architecture',
    //     debugShowCheckedModeBanner: false,
    //     theme: lightTheme,
    //     darkTheme: darkTheme,
    //     home: const LoginPage(),
    //   ),
    // );
  }
}
