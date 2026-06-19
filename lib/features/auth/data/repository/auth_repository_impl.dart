import 'package:test_clean_architecture/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:test_clean_architecture/features/auth/data/model/login_response.dart';
import 'package:test_clean_architecture/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;

  AuthRepositoryImpl({required this.authRemoteDatasource});

  @override
  Future<LoginResponse> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await authRemoteDatasource.loginWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}
