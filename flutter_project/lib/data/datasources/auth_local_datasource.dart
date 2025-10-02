import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';

/// Data Source local para autenticação (Data Layer)
/// Responsável por salvar/recuperar dados localmente
abstract class AuthLocalDataSource {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> deleteToken();
  Future<bool> hasToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> saveToken(String token) async {
    try {
      await sharedPreferences.setString(
        AppConstants.accessTokenKey,
        token,
      );
    } catch (e) {
      throw CacheException('Erro ao salvar token');
    }
  }

  @override
  Future<String?> getToken() async {
    try {
      return sharedPreferences.getString(AppConstants.accessTokenKey);
    } catch (e) {
      throw CacheException('Erro ao obter token');
    }
  }

  @override
  Future<void> deleteToken() async {
    try {
      await sharedPreferences.remove(AppConstants.accessTokenKey);
    } catch (e) {
      throw CacheException('Erro ao remover token');
    }
  }

  @override
  Future<bool> hasToken() async {
    try {
      final token = await getToken();
      return token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
