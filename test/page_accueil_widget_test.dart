import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liste_etudiants/main.dart';

void main() {
  testWidgets('La liste des étudiants s’affiche et la navigation fonctionne', (WidgetTester tester) async {
    // Charger l'application
    await tester.pumpWidget(const MonApplication());
    await tester.pumpAndSettle();

    // Vérifier que le titre de la page s'affiche
    expect(find.text('Liste des étudiants'), findsOneWidget);

    // Vérifier que les noms des étudiants sont visibles
    expect(find.text('Nom: Alice'), findsOneWidget);
    expect(find.text('Nom: Bob'), findsOneWidget);

    // Simuler un clic sur Alice
    await tester.tap(find.text('Nom: Alice'));
    await tester.pumpAndSettle();

    // Vérifier que la page détail affiche les infos
    expect(find.textContaining('Nom : Alice'), findsOneWidget);
  });
}
