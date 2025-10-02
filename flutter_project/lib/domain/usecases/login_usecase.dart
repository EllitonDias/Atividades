import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Caso de uso: Login (Domain Layer)
/// Encapsula a lógica de negócio para fazer login
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  /// Executa o caso de uso
  Future<Either<Failure, User>> call({
    required String email,
    required String password,
  }) async {
    // Aqui você pode adicionar validações de negócio
    if (email.isEmpty || password.isEmpty) {
      return const Left(ValidationFailure('Email e senha são obrigatórios'));
    }

    return await repository.login(email: email, password: password);
  }
}
