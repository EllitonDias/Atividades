import 'package:dio/dio.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';
import '../models/user_model.dart';

/// Data Source remoto para autenticação (Data Layer)
/// Responsável por fazer chamadas HTTP para a API
abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<void> logout();
  Future<UserModel> register(String name, String email, String password);
  Future<UserModel> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await dio.post(
        '${AppConstants.baseUrl}/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data['user']);
      } else {
        throw ServerException('Erro ao fazer login');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkException('Timeout de conexão');
      } else if (e.response?.statusCode == 401) {
        throw AuthException('Email ou senha inválidos');
      } else {
        throw ServerException(e.message ?? 'Erro no servidor');
      }
    }
  }

  @override
  Future<void> logout() async {
    try {
      final response = await dio.post(
        '${AppConstants.baseUrl}/auth/logout',
      );

      if (response.statusCode != 200) {
        throw ServerException('Erro ao fazer logout');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Erro no servidor');
    }
  }

  @override
  Future<UserModel> register(String name, String email, String password) async {
    try {
      final response = await dio.post(
        '${AppConstants.baseUrl}/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 201) {
        return UserModel.fromJson(response.data['user']);
      } else {
        throw ServerException('Erro ao criar conta');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        throw ValidationException('Email já cadastrado');
      } else {
        throw ServerException(e.message ?? 'Erro no servidor');
      }
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await dio.get(
        '${AppConstants.baseUrl}/auth/me',
      );

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw ServerException('Erro ao obter usuário');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw AuthException('Não autenticado');
      } else {
        throw ServerException(e.message ?? 'Erro no servidor');
      }
    }
  }
}
