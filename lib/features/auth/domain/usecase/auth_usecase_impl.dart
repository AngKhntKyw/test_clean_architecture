import 'package:test_clean_architecture/features/auth/data/model/login_response.dart';
import 'package:test_clean_architecture/features/auth/domain/repository/auth_repository.dart';
import 'package:test_clean_architecture/features/auth/domain/usecase/auth_usecase.dart';

class AuthUsecaseImpl implements AuthUsecase {
  final AuthRepository authRepository;

  AuthUsecaseImpl({required this.authRepository});

  @override
  Future<LoginResponse> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await authRepository.loginWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}
