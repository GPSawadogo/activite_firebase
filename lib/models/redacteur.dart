import 'package:cloud_firestore/cloud_firestore.dart';

/// Model : un rédacteur du magazine.
///
/// Aucun widget ni logique de navigation ici, uniquement les données
/// et leur conversion depuis et vers Firestore.
class Redacteur {
  final String id;
  final String nom;
  final String specialite;

  const Redacteur({
    required this.id,
    required this.nom,
    required this.specialite,
  });

  /// Construit un rédacteur à partir d'un document Firestore.
  /// L'identifiant du document sert d'id.
  factory Redacteur.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return Redacteur(
      id: doc.id,
      nom: data['nom'] ?? '',
      specialite: data['specialite'] ?? '',
    );
  }

  /// Champs à enregistrer. L'id n'y figure pas : c'est celui du document.
  Map<String, dynamic> toMap() {
    return {'nom': nom, 'specialite': specialite};
  }
}
