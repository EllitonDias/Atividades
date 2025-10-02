/// Classe base para exceções
class AppException implements Exception {
  final String message;

  AppException(this.message);

  @override
  String toString() => message;
}

/// Exceção de servidor
class ServerException extends AppException {
  ServerException([String message = 'Erro no servidor']) : super(message);
}

/// Exceção de cache
class CacheException extends AppException {
  CacheException([String message = 'Erro ao acessar cache']) : super(message);
}

/// Exceção de rede
class NetworkException extends AppException {
  NetworkException([String message = 'Sem conexão com a internet']) : super(message);
}

/// Exceção de autenticação
class AuthException extends AppException {
  AuthException([String message = 'Erro de autenticação']) : super(message);
}

/// Exceção de validação
class ValidationException extends AppException {
  ValidationException([String message = 'Erro de validação']) : super(message);
}
