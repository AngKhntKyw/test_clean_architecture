import 'package:test_clean_architecture/features/auth/data/model/login_response.dart';

abstract interface class AuthRemoteDatasource {
  Future<LoginResponse> loginWithEmailAndPassword({
    required String email,
    required String password,
  });

  
}
