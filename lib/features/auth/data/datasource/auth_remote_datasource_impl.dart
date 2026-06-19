import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_clean_architecture/core/configs/app_configs.dart';
import 'package:test_clean_architecture/core/constants/constants.dart';
import 'package:test_clean_architecture/core/error/exceptions.dart';
import 'package:test_clean_architecture/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:test_clean_architecture/features/auth/data/model/login_response.dart';

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final http.Client client;
  final SharedPreferences sharedPreferences;

  AuthRemoteDatasourceImpl({
    required this.client,
    required this.sharedPreferences,
  });

  @override
  Future<LoginResponse> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.post(
        Uri.parse(AppConfigs.loginEndpoint),
        body: {'email': email, 'password': password},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonMap =
            jsonDecode(response.body) as Map<String, dynamic>;

        final loginResponse = LoginResponse.fromJson(jsonMap);

        await sharedPreferences.setString(
          AppConstants.accessToken,
          loginResponse.accessToken,
        );

        return loginResponse;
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
