/// Validadores de formulário
class Validators {
  /// Valida email
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email é obrigatório';
    }
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
    );
    
    if (!emailRegex.hasMatch(value)) {
      return 'Email inválido';
    }
    
    return null;
  }

  /// Valida senha
  static String? password(String? value, {int minLength = 6}) {
    if (value == null || value.isEmpty) {
      return 'Senha é obrigatória';
    }
    
    if (value.length < minLength) {
      return 'Senha deve ter no mínimo $minLength caracteres';
    }
    
    return null;
  }

  /// Valida campo obrigatório
  static String? required(String? value, {String fieldName = 'Campo'}) {
    if (value == null || value.isEmpty) {
      return '$fieldName é obrigatório';
    }
    
    return null;
  }

  /// Valida CPF (básico)
  static String? cpf(String? value) {
    if (value == null || value.isEmpty) {
      return 'CPF é obrigatório';
    }
    
    final cpfClean = value.replaceAll(RegExp(r'[^\d]'), '');
    
    if (cpfClean.length != 11) {
      return 'CPF inválido';
    }
    
    return null;
  }

  /// Valida telefone (básico)
  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Telefone é obrigatório';
    }
    
    final phoneClean = value.replaceAll(RegExp(r'[^\d]'), '');
    
    if (phoneClean.length < 10 || phoneClean.length > 11) {
      return 'Telefone inválido';
    }
    
    return null;
  }
}
