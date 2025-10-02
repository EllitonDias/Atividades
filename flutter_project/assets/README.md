# Assets

Pasta para armazenar recursos estáticos do aplicativo.

## Estrutura

- **images/**: Imagens (PNG, JPG, SVG, etc)
- **fonts/**: Fontes customizadas (TTF, OTF)
- **icons/**: Ícones do aplicativo
- **animations/**: Animações (Lottie, Rive, etc)

## Como usar

### Adicionar imagens

1. Coloque a imagem na pasta `assets/images/`
2. Adicione a referência no `pubspec.yaml`:
   ```yaml
   flutter:
     assets:
       - assets/images/logo.png
   ```
3. Use no código:
   ```dart
   Image.asset('assets/images/logo.png')
   ```

### Adicionar fontes

1. Coloque a fonte na pasta `assets/fonts/`
2. Configure no `pubspec.yaml`:
   ```yaml
   flutter:
     fonts:
       - family: CustomFont
         fonts:
           - asset: assets/fonts/CustomFont-Regular.ttf
           - asset: assets/fonts/CustomFont-Bold.ttf
             weight: 700
   ```
3. Use no código:
   ```dart
   Text(
     'Texto',
     style: TextStyle(fontFamily: 'CustomFont'),
   )
   ```
