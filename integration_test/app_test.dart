import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';
import 'package:liste_etudiants/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Test d’intégration : Vérifier calcul moyenne', (WidgetTester tester) async {
    // Lancer l'application
    await tester.pumpWidget(const MonApplication());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Vérifier que le bouton existe
    final boutonMoyenne = find.text('Calculer la moyenne de la classe');
    expect(boutonMoyenne, findsOneWidget);

    // Appuyer sur le bouton
    await tester.tap(boutonMoyenne);
    await tester.pumpAndSettle();

    // Vérifier affichage de la boîte de dialogue
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.textContaining('La moyenne des étudiants'), findsOneWidget);

    // Fermer la boîte
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
  });
}
