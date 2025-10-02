import 'package:intl/intl.dart';

/// Formatadores de texto
class Formatters {
  /// Formata moeda brasileira
  static String currency(double value) {
    final formatter = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'R\$',
      decimalDigits: 2,
    );
    return formatter.format(value);
  }

  /// Formata data
  static String date(DateTime date, {String pattern = 'dd/MM/yyyy'}) {
    final formatter = DateFormat(pattern, 'pt_BR');
    return formatter.format(date);
  }

  /// Formata CPF
  static String cpf(String cpf) {
    final cpfClean = cpf.replaceAll(RegExp(r'[^\d]'), '');
    if (cpfClean.length != 11) return cpf;
    
    return '${cpfClean.substring(0, 3)}.${cpfClean.substring(3, 6)}.${cpfClean.substring(6, 9)}-${cpfClean.substring(9)}';
  }

  /// Formata telefone
  static String phone(String phone) {
    final phoneClean = phone.replaceAll(RegExp(r'[^\d]'), '');
    
    if (phoneClean.length == 11) {
      return '(${phoneClean.substring(0, 2)}) ${phoneClean.substring(2, 7)}-${phoneClean.substring(7)}';
    } else if (phoneClean.length == 10) {
      return '(${phoneClean.substring(0, 2)}) ${phoneClean.substring(2, 6)}-${phoneClean.substring(6)}';
    }
    
    return phone;
  }

  /// Formata CEP
  static String cep(String cep) {
    final cepClean = cep.replaceAll(RegExp(r'[^\d]'), '');
    if (cepClean.length != 8) return cep;
    
    return '${cepClean.substring(0, 5)}-${cepClean.substring(5)}';
  }
}
