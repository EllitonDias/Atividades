/// Rotas do aplicativo
class AppRoutes {
  // Rotas de Autenticação
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  
  // Rotas Principais
  static const String home = '/home';
  static const String profile = '/profile';
  static const String settings = '/settings';
  
  // Exemplo de rota com parâmetro
  static const String detail = '/detail';
  static String detailWithId(String id) => '/detail/$id';
}
