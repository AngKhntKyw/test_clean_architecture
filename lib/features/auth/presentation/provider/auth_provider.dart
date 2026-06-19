import 'package:flutter/material.dart';
import 'package:test_clean_architecture/features/auth/data/model/login_response.dart';
import 'package:test_clean_architecture/features/auth/domain/usecase/auth_usecase.dart';

class AuthProvider extends ChangeNotifier {
  final AuthUsecase authUsecase;

  AuthProvider({required this.authUsecase});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  LoginResponse? _loginResponse;
  LoginResponse? get loginResponse => _loginResponse;

  Future<bool> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));

    try {
      _loginResponse = await authUsecase.loginWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('ServerException: ', '');
      _loginResponse = null;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  

}
