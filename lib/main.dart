import 'package:flutter/material.dart';

void main() {
  runApp(const MonApplication());
}

class Etudiant {
  final String nom;
  final double moyenne;

  const Etudiant({required this.nom, required this.moyenne});
}

class MonApplication extends StatelessWidget {
  const MonApplication({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Étudiants',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => PageAccueil(), // plus de const ici
        '/details': (context) => const DetailPage(),
      },
    );
  }
}

class PageAccueil extends StatelessWidget {
  PageAccueil({Key? key}) : super(key: key);

  final List<Etudiant> etudiants = const [
    Etudiant(nom: 'Alice', moyenne: 17.25),
    Etudiant(nom: 'Bob', moyenne: 16.5),
    Etudiant(nom: 'Charlie', moyenne: 11.75),
    Etudiant(nom: 'David', moyenne: 12.75),
    Etudiant(nom: 'Eve', moyenne: 13.5),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des étudiants'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Liste des étudiants et de leurs moyennes :',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: etudiants.length,
                itemBuilder: (context, index) {
                  final etudiant = etudiants[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: ListTile(
                      title: Text('Nom: ${etudiant.nom}'),
                      subtitle: Text('Moyenne : ${etudiant.moyenne}'),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/details',
                          arguments: etudiant,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final moyenne = calculerMoyenne(etudiants);
                afficherMoyenne(context, moyenne);
              },
              child: const Text('Calculer la moyenne de la classe'),
            ),
          ],
        ),
      ),
    );
  }

  double calculerMoyenne(List<Etudiant> liste) {
    if (liste.isEmpty) return 0;
    double total = 0;
    for (var e in liste) {
      total += e.moyenne;
    }
    return total / liste.length;
  }

  void afficherMoyenne(BuildContext context, double moyenne) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Moyenne de la classe'),
        content: Text('La moyenne des étudiants est : ${moyenne.toStringAsFixed(2)}'),
        actions: [
          TextButton(
            child: const Text('OK'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  const DetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final etudiant = ModalRoute.of(context)!.settings.arguments as Etudiant;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails de l\'étudiant'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Nom : ${etudiant.nom}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              'Moyenne : ${etudiant.moyenne}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
