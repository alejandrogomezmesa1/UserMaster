import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:taller2/main.dart';

void main() {
  testWidgets('Flujo completo: splash, login, dashboard y cerrar sesión',
      (tester) async {
    await tester.pumpWidget(const UserMasterApp());
    expect(find.byType(FlutterLogo), findsOneWidget);

    // Splash -> Login a los 3 s
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Ingresar'), findsOneWidget);

    // Ingresar muestra el indicador y a los 2 s va al Dashboard
    await tester.tap(find.text('Ingresar'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Hola, Usuario'), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(5));

    // Perfil -> Cerrar sesión vuelve al Login sin historial
    await tester.tap(find.text('Perfil').last);
    await tester.pumpAndSettle();
    expect(find.text('usuario@usermaster.com'), findsOneWidget);
    await tester.tap(find.text('Cerrar sesión'));
    await tester.pumpAndSettle();
    expect(find.text('Ingresar'), findsOneWidget);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    expect(navigator.canPop(), isFalse);
  });

  testWidgets('Registro valida que las contraseñas coincidan', (tester) async {
    await tester.pumpWidget(const UserMasterApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Registrarse'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Ana');
    await tester.enterText(fields.at(1), 'ana@correo.com');
    await tester.enterText(fields.at(2), '123456');
    await tester.enterText(fields.at(3), '654321');
    await tester.ensureVisible(find.byType(FilledButton));
    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    expect(find.text('Las contraseñas no coinciden'), findsOneWidget);

    await tester.enterText(fields.at(3), '123456');
    await tester.ensureVisible(find.byType(FilledButton));
    await tester.tap(find.byType(FilledButton));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Ingresar'), findsOneWidget);
  });

  testWidgets('Recuperar contraseña muestra un SnackBar', (tester) async {
    await tester.pumpWidget(const UserMasterApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await tester.tap(find.text('¿Olvidaste tu contraseña?'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'ana@correo.com');
    await tester.tap(find.text('Enviar enlace de recuperación'));
    await tester.pump();
    expect(find.text('Enlace de recuperación enviado a ana@correo.com'),
        findsOneWidget);
  });
}
