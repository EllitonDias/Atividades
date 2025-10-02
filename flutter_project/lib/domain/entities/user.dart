import 'package:equatable/equatable.dart';

/// Entidade de Usuário (Domain Layer)
/// Esta classe representa a entidade pura de negócio, sem dependências externas
class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? avatar;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.avatar,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, name, email, avatar, createdAt];
}
