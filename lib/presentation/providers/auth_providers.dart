import 'package:digibook/data/repositories/auth_repository_impl.dart';
import 'package:digibook/domain/repositories/auth_repository.dart';
import 'package:digibook/domain/usecases/login_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl();
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.read(authRepositoryProvider));
});