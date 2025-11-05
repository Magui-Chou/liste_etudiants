import 'package:flutter_test/flutter_test.dart';
import 'package:liste_etudiants/main.dart';

void main() {
  test('Vérifier que calculerMoyenne retourne la bonne moyenne', () {
    // On crée une instance de PageAccueil pour accéder à la fonction
    final page = PageAccueil();

    // Liste test
    final etudiantsTest = [
      Etudiant(nom: 'Test1', moyenne: 10.0),
      Etudiant(nom: 'Test2', moyenne: 14.0),
      Etudiant(nom: 'Test3', moyenne: 16.0),
    ];

    // On calcule la moyenne
    final moyenne = page.calculerMoyenne(etudiantsTest);

    // La moyenne attendue = (10 + 14 + 16) / 3 = 13.33
    expect(moyenne, closeTo(13.33, 0.01));
  });
}
