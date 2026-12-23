import 'package:material_ui/material_ui.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../widgets/messages.dart';

/// Page de confirmation avant la suppression définitive d'un rédacteur.
class SupprimerRedacteurPage extends StatelessWidget {
  final Redacteur redacteur;
  final RedacteurController controller;

  const SupprimerRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });

  Future<void> _supprimer(BuildContext context) async {
    try {
      await controller.supprimerRedacteur(redacteur.id);
      if (!context.mounted) return;
      await afficherSucces(
        context,
        titre: 'Suppression réussie',
        message: 'Le rédacteur "${redacteur.nom}" a été supprimé.',
      );
      if (context.mounted) Navigator.of(context).pop();
    } on RedacteurException catch (e) {
      if (context.mounted) afficherErreur(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supprimer le Rédacteur'),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                size: 72,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                'Voulez-vous vraiment supprimer le rédacteur '
                '"${redacteur.nom}" ?',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 8),
              Text(
                'Spécialité : ${redacteur.specialite}',
                style: const TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: () => _supprimer(context),
                icon: const Icon(Icons.delete),
                label: const Text('Supprimer le rédacteur'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Annuler'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
