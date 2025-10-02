import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/user.dart';

/// Interface do repositório de autenticação (Domain Layer)
/// Define o contrato que será implementado na Data Layer
abstract class AuthRepository {
  /// Faz login do usuário
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });

  /// Faz logout do usuário
  Future<Either<Failure, void>> logout();

  /// Registra novo usuário
  Future<Either<Failure, User>> register({
    required String name,
    required String email,
    required String password,
  });

  /// Obtém usuário atual
  Future<Either<Failure, User>> getCurrentUser();

  /// Verifica se usuário está autenticado
  Future<bool> isAuthenticated();
}
