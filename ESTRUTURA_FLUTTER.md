# 📱 Estrutura de Pastas Ideal para Projeto Flutter

## 🎯 Visão Geral

Criei uma estrutura de projeto Flutter completa e profissional seguindo **Clean Architecture** e as melhores práticas da comunidade. O projeto está localizado em `/workspace/flutter_project/`.

## 📂 Estrutura Criada

```
flutter_project/
├── lib/
│   ├── core/                          # 🔧 Código compartilhado
│   │   ├── constants/
│   │   │   └── app_constants.dart     # Constantes globais
│   │   ├── errors/
│   │   │   ├── exceptions.dart        # Exceções customizadas
│   │   │   └── failures.dart          # Classes de falha
│   │   ├── theme/
│   │   │   ├── app_colors.dart        # Paleta de cores
│   │   │   └── app_theme.dart         # Temas claro/escuro
│   │   ├── routes/
│   │   │   └── app_routes.dart        # Rotas do app
│   │   └── utils/
│   │       ├── validators.dart        # Validadores de formulário
│   │       └── formatters.dart        # Formatadores (CPF, data, etc)
│   │
│   ├── domain/                         # 💼 Regras de Negócio
│   │   ├── entities/
│   │   │   └── user.dart              # Entidade User
│   │   ├── repositories/
│   │   │   └── auth_repository.dart   # Interface do repositório
│   │   └── usecases/
│   │       └── login_usecase.dart     # Caso de uso de login
│   │
│   ├── data/                           # 📊 Camada de Dados
│   │   ├── models/
│   │   │   └── user_model.dart        # Model com serialização
│   │   ├── datasources/
│   │   │   ├── auth_remote_datasource.dart  # API calls
│   │   │   └── auth_local_datasource.dart   # Storage local
│   │   └── repositories/
│   │       └── auth_repository_impl.dart    # Implementação do repo
│   │
│   ├── presentation/                   # 🎨 Interface do Usuário
│   │   ├── pages/
│   │   │   ├── login_page.dart        # Tela de login
│   │   │   └── home_page.dart         # Tela inicial
│   │   └── widgets/
│   │       ├── custom_button.dart     # Botões reutilizáveis
│   │       └── loading_widget.dart    # Widgets de estado
│   │
│   └── main.dart                       # Ponto de entrada
│
├── assets/                             # 🖼️ Recursos estáticos
│   ├── images/
│   ├── fonts/
│   ├── icons/
│   └── animations/
│
├── test/                               # 🧪 Testes
│   ├── unit/                          # Testes unitários
│   ├── widget/                        # Testes de widgets
│   └── integration/                   # Testes de integração
│
├── pubspec.yaml                        # 📦 Dependências
├── analysis_options.yaml               # 🔍 Configuração do linter
├── .gitignore                          # Git ignore
├── README.md                           # Documentação principal
└── CONTRIBUTING.md                     # Guia de contribuição
```

## 🏗️ Arquitetura - Clean Architecture

### Fluxo de Dados

```
┌─────────────────┐
│  Presentation   │  (UI - Pages, Widgets, BLoC)
└────────┬────────┘
         │ depende de
         ↓
┌─────────────────┐
│     Domain      │  (Regras de Negócio - Entities, UseCases)
└────────┬────────┘
         ↑ implementa
         │
┌─────────────────┐
│      Data       │  (Implementação - Repositories, DataSources)
└─────────────────┘
```

### Camadas

#### 1️⃣ **Domain Layer** (Núcleo)
- **Entidades**: Objetos de negócio puros
- **Use Cases**: Ações que o usuário pode fazer
- **Repositórios**: Interfaces (contratos)
- **Independente** de frameworks e bibliotecas

#### 2️⃣ **Data Layer** (Implementação)
- **Models**: Entidades + serialização JSON
- **Data Sources**: API, Database, Cache
- **Repository Impl**: Implementação das interfaces
- **Converte** exceções em failures

#### 3️⃣ **Presentation Layer** (UI)
- **Pages**: Telas do aplicativo
- **Widgets**: Componentes reutilizáveis
- **State Management**: BLoC, Provider, etc
- **Consome** use cases do domain

#### 4️⃣ **Core Layer** (Compartilhado)
- **Constants**: URLs, chaves, configurações
- **Errors**: Exceções e failures
- **Utils**: Validators, formatters, helpers
- **Theme**: Cores, estilos, temas

## 📋 Arquivos Importantes Criados

### 1. Código Base

✅ **Entities e Models**
- `user.dart` - Entidade de usuário
- `user_model.dart` - Model com JSON serialization

✅ **Repository Pattern**
- `auth_repository.dart` - Interface
- `auth_repository_impl.dart` - Implementação

✅ **Data Sources**
- `auth_remote_datasource.dart` - Chamadas HTTP
- `auth_local_datasource.dart` - Storage local

✅ **Use Cases**
- `login_usecase.dart` - Lógica de login

✅ **UI Components**
- `login_page.dart` - Tela de login completa
- `home_page.dart` - Tela inicial com drawer
- `custom_button.dart` - Botões customizados
- `loading_widget.dart` - Estados de loading/erro

### 2. Core Files

✅ **Theme**
- `app_colors.dart` - Paleta de cores
- `app_theme.dart` - Temas claro/escuro

✅ **Utils**
- `validators.dart` - Email, senha, CPF, telefone
- `formatters.dart` - Moeda, data, CPF, CEP

✅ **Errors**
- `failures.dart` - ServerFailure, NetworkFailure, etc
- `exceptions.dart` - Exceções customizadas

### 3. Configuração

✅ **pubspec.yaml** - Dependências principais:
- flutter_bloc (state management)
- dio (networking)
- shared_preferences (storage)
- get_it (dependency injection)
- dartz (functional programming)
- equatable (value equality)

✅ **analysis_options.yaml** - Linter configurado

✅ **Documentação**
- README.md - Documentação completa
- CONTRIBUTING.md - Guia de contribuição

## 🚀 Como Usar

### 1. Inicializar Projeto Flutter

Se ainda não tem um projeto Flutter, crie um:

```bash
cd /workspace/flutter_project
flutter create .
```

### 2. Instalar Dependências

```bash
flutter pub get
```

### 3. Estrutura de Features

Para adicionar uma nova feature, siga o padrão:

```
lib/
├── data/
│   ├── models/produto_model.dart
│   ├── datasources/produto_datasource.dart
│   └── repositories/produto_repository_impl.dart
├── domain/
│   ├── entities/produto.dart
│   ├── repositories/produto_repository.dart
│   └── usecases/get_produtos_usecase.dart
└── presentation/
    ├── pages/produtos_page.dart
    └── blocs/produtos_bloc.dart
```

### 4. Exemplo de Implementação Completa

#### Criar Entidade (Domain)
```dart
// lib/domain/entities/produto.dart
class Produto extends Equatable {
  final String id;
  final String nome;
  final double preco;
  
  const Produto({
    required this.id,
    required this.nome,
    required this.preco,
  });
  
  @override
  List<Object> get props => [id, nome, preco];
}
```

#### Criar Model (Data)
```dart
// lib/data/models/produto_model.dart
class ProdutoModel extends Produto {
  const ProdutoModel({
    required super.id,
    required super.nome,
    required super.preco,
  });
  
  factory ProdutoModel.fromJson(Map<String, dynamic> json) {
    return ProdutoModel(
      id: json['id'],
      nome: json['nome'],
      preco: json['preco'].toDouble(),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'preco': preco,
    };
  }
}
```

## 🎨 Recursos Visuais

### Tela de Login
- ✅ Campos de email e senha com validação
- ✅ Botão de login com loading state
- ✅ Link "Esqueci a senha"
- ✅ Botão de criar conta
- ✅ Design moderno e responsivo

### Tela Home
- ✅ AppBar com ações
- ✅ Drawer lateral com perfil
- ✅ Grid de cards
- ✅ FAB (Floating Action Button)

## 🧪 Testes

Estrutura de testes criada:

```bash
# Rodar todos os testes
flutter test

# Rodar testes específicos
flutter test test/unit/
flutter test test/widget/

# Cobertura de testes
flutter test --coverage
```

## 📚 Próximos Passos

1. **State Management**: Implementar BLoC/Provider/GetX
2. **Dependency Injection**: Configurar GetIt
3. **Navegação**: Implementar rotas nomeadas ou go_router
4. **API Integration**: Conectar com backend real
5. **Testes**: Implementar testes unitários e de integração
6. **CI/CD**: Configurar pipeline de deployment

## 🔗 Recursos Úteis

- [Flutter Documentation](https://docs.flutter.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [BLoC Pattern](https://bloclibrary.dev/)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)

## 💡 Dicas

1. **Mantenha a separação de camadas** - Não misture lógica de UI com regras de negócio
2. **Use dependency injection** - Facilita testes e manutenção
3. **Teste seu código** - Aim for 80%+ code coverage
4. **Documente** - Código autodocumentado + comentários quando necessário
5. **Seja consistente** - Siga os padrões estabelecidos

---

**Estrutura criada com sucesso! 🎉**

Para começar a desenvolver, navegue até `/workspace/flutter_project/` e execute `flutter run`.
