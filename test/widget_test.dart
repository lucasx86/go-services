import 'package:flutter_test/flutter_test.dart';
import 'package:go_services/app.dart';
import 'package:go_services/screens/auth/login_page.dart';

/// Confirma que o aplicativo inicia na tela de acesso.
///
/// Este teste não depende de autenticação real nem de dados externos.
void main() {
  testWidgets('O aplicativo inicia na tela de login', (tester) async {
    // Monta a aplicação e aguarda a primeira renderização.
    await tester.pumpWidget(const GoServicesApp());

    // Verifica se a tela inicial foi exibida.
    expect(find.byType(LoginPage), findsOneWidget);
  });
}
