# Guia de Contribuição

## Padrões de Código

### 1. Nomenclatura

- **Classes**: PascalCase (ex: `UserRepository`)
- **Arquivos**: snake_case (ex: `user_repository.dart`)
- **Variáveis/Funções**: camelCase (ex: `getUserData`)
- **Constantes**: camelCase com `static const` (ex: `static const maxRetries = 3`)

### 2. Organização de Imports

```dart
// 1. Imports do Dart
import 'dart:async';

// 2. Imports de packages externos
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

// 3. Imports relativos do projeto
import '../domain/entities/user.dart';
import '../../core/errors/failures.dart';
```

### 3. Estrutura de Classes

```dart
class MyClass {
  // 1. Constantes estáticas
  static const int maxValue = 100;
  
  // 2. Propriedades públicas
  final String name;
  
  // 3. Propriedades privadas
  final String _id;
  
  // 4. Construtor
  MyClass({required this.name, required String id}) : _id = id;
  
  // 5. Métodos públicos
  void doSomething() {}
  
  // 6. Métodos privados
  void _privateMethod() {}
}
```

### 4. Clean Architecture

Siga as camadas:

```
Presentation -> Domain <- Data
     ↓            ↓         ↓
   Pages     Entities   Models
   Widgets   UseCases   DataSources
   BLoCs     Repos      RepoImpl
```

**Regras:**
- Presentation depende de Domain
- Data depende de Domain
- Domain não depende de nada
- Core pode ser usado por todos

### 5. Tratamento de Erros

Use `Either` para retornar sucesso ou falha:

```dart
Future<Either<Failure, User>> login(String email, String password) async {
  try {
    final user = await remoteDataSource.login(email, password);
    return Right(user);
  } on ServerException catch (e) {
    return Left(ServerFailure(e.message));
  }
}
```

### 6. State Management

Escolha um e mantenha consistente:
- BLoC (recomendado para projetos grandes)
- Provider (médio)
- GetX (rápido, mas menos testável)
- Riverpod (moderno)

### 7. Testes

Todo código deve ter testes:

```dart
// Testes unitários
test/unit/

// Testes de widgets
test/widget/

// Testes de integração
test/integration/
```

Cobertura mínima: 80%

### 8. Commits

Use Conventional Commits:

```
feat: adiciona login com email
fix: corrige validação de CPF
docs: atualiza README
test: adiciona testes para UserRepository
refactor: melhora estrutura de pastas
```

### 9. Pull Requests

1. Crie uma branch: `git checkout -b feature/minha-feature`
2. Faça commits pequenos e descritivos
3. Rode os testes: `flutter test`
4. Rode o linter: `flutter analyze`
5. Abra o PR com descrição clara

### 10. Code Review

Checklist:
- [ ] Código segue os padrões do projeto
- [ ] Testes passam
- [ ] Sem warnings do linter
- [ ] Documentação atualizada
- [ ] Performance aceitável
- [ ] Sem código duplicado

## Comandos Úteis

```bash
# Instalar dependências
flutter pub get

# Rodar app
flutter run

# Rodar testes
flutter test

# Rodar linter
flutter analyze

# Formatar código
dart format .

# Gerar código (build_runner)
flutter pub run build_runner build --delete-conflicting-outputs

# Limpar build
flutter clean
```

## Recursos

- [Flutter Style Guide](https://github.com/flutter/flutter/wiki/Style-guide-for-Flutter-repo)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
