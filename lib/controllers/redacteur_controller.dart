import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/redacteur.dart';

/// Erreur dont le message peut être affiché tel quel à l'utilisateur.
class RedacteurException implements Exception {
  final String message;

  const RedacteurException(this.message);

  @override
  String toString() => message;
}

/// Controller : seule classe de l'application qui accède à Firestore.
class RedacteurController {
  static const String _collection = 'redacteurs';
  static const Duration _delaiMax = Duration(seconds: 10);

  final FirebaseFirestore _firestore;

  /// [firestore] permet aux tests de fournir une base simulée.
  /// L'application utilise l'instance Firebase par défaut.
  RedacteurController({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  /// READ : émet la liste à chaque modification de la collection.
  Stream<QuerySnapshot> get redacteursStream =>
      _firestore.collection(_collection).snapshots();

  /// CREATE : Firestore génère l'identifiant du document.
  Future<void> ajouterRedacteur(String nom, String specialite) {
    final redacteur = Redacteur(id: '', nom: nom, specialite: specialite);
    return _executer(
      () => _firestore.collection(_collection).add(redacteur.toMap()),
    );
  }

  /// UPDATE : met à jour le document [id].
  Future<void> modifierRedacteur(String id, String nom, String specialite) {
    final redacteur = Redacteur(id: id, nom: nom, specialite: specialite);
    return _executer(
      () =>
          _firestore.collection(_collection).doc(id).update(redacteur.toMap()),
    );
  }

  /// DELETE : supprime le document [id].
  Future<void> supprimerRedacteur(String id) {
    return _executer(() => _firestore.collection(_collection).doc(id).delete());
  }

  /// Exécute une écriture et traduit les erreurs techniques en message clair.
  ///
  /// Hors connexion, Firestore garde l'écriture en attente et le Future ne se
  /// termine pas : le délai évite de bloquer l'écran indéfiniment.
  Future<void> _executer(Future<void> Function() operation) async {
    try {
      await operation().timeout(_delaiMax);
    } on TimeoutException {
      throw const RedacteurException(
        'Serveur injoignable. L\'opération est en attente et sera envoyée '
        'automatiquement au retour de la connexion.',
      );
    } on FirebaseException catch (e) {
      throw RedacteurException(switch (e.code) {
        'permission-denied' =>
          'Accès refusé : vérifiez les règles de sécurité Firestore.',
        'not-found' => 'Ce rédacteur n\'existe plus.',
        'unavailable' => 'Service indisponible. Vérifiez votre connexion.',
        _ => 'Erreur Firestore (${e.code}).',
      });
    }
  }
}
