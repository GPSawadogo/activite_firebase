import 'package:activite_firebase/controllers/redacteur_controller.dart';
import 'package:activite_firebase/models/redacteur.dart';
import 'package:activite_firebase/views/page_accueil.dart';
import 'package:activite_firebase/views/redacteur_info_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Ces tests utilisent une base Firestore simulée en mémoire :
// ils ne nécessitent ni connexion ni projet Firebase.
void main() {
  late FakeFirebaseFirestore base;
  late RedacteurController controller;

  setUp(() {
    base = FakeFirebaseFirestore();
    controller = RedacteurController(firestore: base);
  });

  Future<List<Redacteur>> lire() async {
    final resultat = await base.collection('redacteurs').get();
    return resultat.docs.map(Redacteur.fromFirestore).toList();
  }

  group('RedacteurController', () {
    test('ajoute, modifie puis supprime un rédacteur', () async {
      await controller.ajouterRedacteur('Eric Lamotte', 'Mode');
      var liste = await lire();
      expect(liste.single.toMap(), {
        'nom': 'Eric Lamotte',
        'specialite': 'Mode',
      });

      await controller.modifierRedacteur(liste.single.id, 'Eric L.', 'Sport');
      liste = await lire();
      expect(liste.single.nom, 'Eric L.');
      expect(liste.single.specialite, 'Sport');

      await controller.supprimerRedacteur(liste.single.id);
      expect(await lire(), isEmpty);
    });

    test('traduit une erreur Firestore en message lisible', () {
      expect(
        controller.modifierRedacteur('inexistant', 'A', 'B'),
        throwsA(
          isA<RedacteurException>().having(
            (e) => e.message,
            'message',
            'Ce rédacteur n\'existe plus.',
          ),
        ),
      );
    });

    test('un document incomplet ne provoque pas d\'erreur', () async {
      await base.collection('redacteurs').add({'nom': 'Sans spécialité'});
      expect((await lire()).single.specialite, '');
    });
  });

  group('Interface', () {
    testWidgets('ajout depuis le Drawer, avec validation', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: PageAccueil(controller: controller)),
      );
      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ajouter un Rédacteur'));
      await tester.pumpAndSettle();

      // Champs vides ou composés d'espaces : rien n'est enregistré.
      await tester.enterText(find.byType(TextFormField).first, '   ');
      await tester.tap(find.text('Ajouter le rédacteur'));
      await tester.pumpAndSettle();
      expect(find.text('Veuillez saisir le nom.'), findsOneWidget);
      expect(find.text('Veuillez saisir la spécialité.'), findsOneWidget);
      expect(await lire(), isEmpty);

      await tester.enterText(find.byType(TextFormField).first, ' Alice ');
      await tester.enterText(find.byType(TextFormField).last, ' News ');
      await tester.pump();
      expect(find.text('Veuillez saisir le nom.'), findsNothing);
      await tester.tap(find.text('Ajouter le rédacteur'));
      await tester.pumpAndSettle();
      expect(find.text('Rédacteur ajouté avec succès !'), findsOneWidget);
      expect((await lire()).single.toMap(), {
        'nom': 'Alice',
        'specialite': 'News',
      });

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.text('Bienvenue au Magazine Infos'), findsOneWidget);
    });

    testWidgets('liste en temps réel, modification et suppression', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(home: RedacteurInfoPage(controller: controller)),
      );
      await tester.pumpAndSettle();
      expect(find.text('Aucun rédacteur trouvé.'), findsOneWidget);

      // Un ajout fait ailleurs apparaît sans recharger la page.
      await base.collection('redacteurs').add({
        'nom': 'Christine',
        'specialite': 'Mode',
      });
      await tester.pumpAndSettle();
      expect(find.text('Christine'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.edit));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(TextFormField, 'Christine'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).last, 'People');
      await tester.tap(find.text('Enregistrer les modifications'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.text('People'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.delete));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Annuler'));
      await tester.pumpAndSettle();
      expect(await lire(), hasLength(1));

      await tester.tap(find.byIcon(Icons.delete));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Supprimer le rédacteur'));
      await tester.pumpAndSettle();
      expect(find.text('Suppression réussie'), findsOneWidget);
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.text('Aucun rédacteur trouvé.'), findsOneWidget);
    });

    testWidgets('affiche un message si la lecture échoue', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: RedacteurInfoPage(controller: _FluxEnErreur())),
      );
      await tester.pumpAndSettle();
      expect(
        find.textContaining('Impossible de charger les rédacteurs'),
        findsOneWidget,
      );
    });
  });
}

class _FluxEnErreur extends RedacteurController {
  _FluxEnErreur() : super(firestore: FakeFirebaseFirestore());

  @override
  Stream<QuerySnapshot> get redacteursStream =>
      Stream.error(Exception('hors ligne'));
}
