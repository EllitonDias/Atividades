# Estrutura de Pastas - Projeto Flutter

## 📁 Organização do Projeto

Esta estrutura segue os princípios de **Clean Architecture** e as melhores práticas da comunidade Flutter.

```
flutter_project/
├── lib/
│   ├── core/                      # Código compartilhado em todo o app
│   │   ├── constants/            # Constantes globais (API URLs, chaves, etc)
│   │   ├── errors/               # Classes de erro customizadas
│   │   ├── usecases/             # Casos de uso base abstratos
│   │   ├── utils/                # Funções utilitárias e helpers
│   │   ├── theme/                # Temas, cores, estilos do app
│   │   └── routes/               # Configuração de rotas
│   │
│   ├── data/                      # Camada de Dados
│   │   ├── datasources/          # Fontes de dados (API, Local DB)
│   │   ├── models/               # Modelos de dados (JSON serialization)
│   │   └── repositories/         # Implementações dos repositórios
│   │
│   ├── domain/                    # Camada de Domínio (Regras de Negócio)
│   │   ├── entities/             # Entidades do negócio
│   │   ├── repositories/         # Interfaces dos repositórios
│   │   └── usecases/             # Casos de uso específicos
│   │
│   ├── presentation/              # Camada de Apresentação (UI)
│   │   ├── pages/                # Telas do aplicativo
│   │   ├── widgets/              # Widgets reutilizáveis
│   │   ├── providers/            # Providers (se usar Provider)
│   │   ├── blocs/                # BLoC (se usar BLoC pattern)
│   │   └── controllers/          # Controllers (se usar GetX ou MVC)
│   │
│   └── main.dart                 # Ponto de entrada do app
│
├── assets/                        # Recursos estáticos
│   ├── images/                   # Imagens (PNG, JPG, etc)
│   ├── fonts/                    # Fontes customizadas
│   ├── icons/                    # Ícones
│   └── animations/               # Animações (Lottie, Rive, etc)
│
├── test/                          # Testes
│   ├── unit/                     # Testes unitários
│   ├── widget/                   # Testes de widgets
│   └── integration/              # Testes de integração
│
├── pubspec.yaml                  # Dependências do projeto
└── README.md                     # Este arquivo

```

## 🏗️ Camadas da Arquitetura

### 1. **Presentation Layer** (UI)
- **Responsabilidade**: Gerenciar a interface do usuário e interações
- **Contém**: Páginas, Widgets, State Management (BLoC, Provider, GetX)
- **Depende de**: Domain Layer

### 2. **Domain Layer** (Regras de Negócio)
- **Responsabilidade**: Lógica de negócio pura, independente de frameworks
- **Contém**: Entidades, Use Cases, Interfaces de Repositórios
- **Depende de**: Nada (camada mais interna)

### 3. **Data Layer** (Fontes de Dados)
- **Responsabilidade**: Implementar acesso a dados (API, Database, Cache)
- **Contém**: Models, Implementações de Repositórios, Data Sources
- **Depende de**: Domain Layer

### 4. **Core Layer** (Compartilhado)
- **Responsabilidade**: Código compartilhado entre todas as camadas
- **Contém**: Constantes, Utils, Errors, Themes, Routes

## 📝 Exemplo de Uso

### Exemplo de Feature: Autenticação

```
lib/
├── data/
│   ├── datasources/
│   │   └── auth_remote_datasource.dart
│   ├── models/
│   │   └── user_model.dart
│   └── repositories/
│       └── auth_repository_impl.dart
│
├── domain/
│   ├── entities/
│   │   └── user.dart
│   ├── repositories/
│   │   └── auth_repository.dart
│   └── usecases/
│       ├── login_usecase.dart
│       └── logout_usecase.dart
│
└── presentation/
    ├── pages/
    │   ├── login_page.dart
    │   └── home_page.dart
    ├── widgets/
    │   └── custom_button.dart
    └── blocs/
        └── auth_bloc.dart
```

## 🔧 Configuração Inicial

### 1. Criar projeto Flutter
```bash
flutter create nome_do_projeto
cd nome_do_projeto
```

### 2. Adicionar dependências comuns (pubspec.yaml)
```yaml
dependencies:
  # State Management
  flutter_bloc: ^8.1.3
  # ou provider: ^6.1.1
  # ou get: ^4.6.6
  
  # Networking
  http: ^1.1.0
  dio: ^5.4.0
  
  # Local Storage
  shared_preferences: ^2.2.2
  hive: ^2.2.3
  
  # Dependency Injection
  get_it: ^7.6.4
  injectable: ^2.3.2
  
  # Utilities
  equatable: ^2.0.5
  dartz: ^0.10.1
```

### 3. Configurar assets (pubspec.yaml)
```yaml
flutter:
  assets:
    - assets/images/
    - assets/fonts/
    - assets/icons/
    - assets/animations/
  
  fonts:
    - family: CustomFont
      fonts:
        - asset: assets/fonts/CustomFont-Regular.ttf
        - asset: assets/fonts/CustomFont-Bold.ttf
          weight: 700
```

## ✅ Vantagens desta Estrutura

1. **Separação de Responsabilidades**: Cada camada tem sua função específica
2. **Testabilidade**: Facilita a criação de testes unitários e de integração
3. **Manutenibilidade**: Código organizado é mais fácil de manter
4. **Escalabilidade**: Estrutura preparada para crescimento do projeto
5. **Independência**: Camadas desacopladas facilitam mudanças
6. **Reutilização**: Código compartilhado em `core/` e `widgets/`

## 📚 Recursos Adicionais

- [Clean Architecture - Robert C. Martin](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Architecture Samples](https://github.com/brianegan/flutter_architecture_samples)
- [Flutter Best Practices](https://docs.flutter.dev/development/best-practices)

## 🚀 Próximos Passos

1. Configure seu state management preferido (BLoC, Provider, GetX, Riverpod)
2. Implemente dependency injection com GetIt
3. Configure navegação com rotas nomeadas
4. Adicione tratamento de erros global
5. Configure temas claro/escuro
6. Implemente testes unitários

---

**Dica**: Esta estrutura é flexível. Adapte-a conforme as necessidades do seu projeto!
