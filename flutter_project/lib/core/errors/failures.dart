import 'package:equatable/equatable.dart';

/// Classe base para falhas
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

/// Falha de servidor
class ServerFailure extends Failure {
  const ServerFailure([String message = 'Erro no servidor']) : super(message);
}

/// Falha de cache/armazenamento local
class CacheFailure extends Failure {
  const CacheFailure([String message = 'Erro ao acessar cache']) : super(message);
}

/// Falha de rede
class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'Sem conexão com a internet']) : super(message);
}

/// Falha de autenticação
class AuthFailure extends Failure {
  const AuthFailure([String message = 'Erro de autenticação']) : super(message);
}

/// Falha de validação
class ValidationFailure extends Failure {
  const ValidationFailure([String message = 'Erro de validação']) : super(message);
}
