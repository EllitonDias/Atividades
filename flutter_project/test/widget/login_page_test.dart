import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

// Este é um exemplo de teste de widget
// Para executar: flutter test

void main() {
  group('LoginPage Widget Tests', () {
    testWidgets('deve exibir campos de email e senha', (WidgetTester tester) async {
      // TODO: Implementar teste
      // await tester.pumpWidget(MyApp());
      // expect(find.byType(TextFormField), findsNWidgets(2));
    });

    testWidgets('deve validar email vazio', (WidgetTester tester) async {
      // TODO: Implementar teste
    });

    testWidgets('deve mostrar loading ao fazer login', (WidgetTester tester) async {
      // TODO: Implementar teste
    });
  });
}
