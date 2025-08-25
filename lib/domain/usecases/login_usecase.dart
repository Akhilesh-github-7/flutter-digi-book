import 'package:digibook/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<Exception, void>> execute(String email, String password) async {
    try {
      await repository.login(email, password);
      return const Right(null);
    } catch (e) {
      return Left(Exception('Login failed'));
    }
  }
}