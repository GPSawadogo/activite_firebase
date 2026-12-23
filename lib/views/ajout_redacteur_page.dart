import 'package:material_ui/material_ui.dart';

import '../controllers/redacteur_controller.dart';
import '../widgets/champ_redacteur.dart';
import '../widgets/messages.dart';

/// Formulaire d'ajout d'un rédacteur.
class AjoutRedacteurPage extends StatefulWidget {
  final RedacteurController controller;

  const AjoutRedacteurPage({super.key, required this.controller});

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();
  bool _enCours = false;

  final ButtonStyle stylebouton = ElevatedButton.styleFrom(
    backgroundColor: Colors.pink,
    foregroundColor: Colors.white,
    minimumSize: const Size.fromHeight(48),
  );

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  Future<void> _ajouterRedacteur() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _enCours = true);
    try {
      await widget.controller.ajouterRedacteur(
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) return;
      await afficherSucces(
        context,
        titre: 'Succès',
        message: 'Rédacteur ajouté avec succès !',
      );
      if (mounted) Navigator.of(context).pop();
    } on RedacteurException catch (e) {
      if (mounted) afficherErreur(context, e);
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un Rédacteur')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              ChampRedacteur(
                controller: _nomController,
                etiquette: 'Nom',
                icone: Icons.person,
                messageSiVide: 'Veuillez saisir le nom.',
              ),
              const SizedBox(height: 16),
              ChampRedacteur(
                controller: _specialiteController,
                etiquette: 'Spécialité',
                icone: Icons.work,
                messageSiVide: 'Veuillez saisir la spécialité.',
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: stylebouton,
                // Désactivé pendant l'envoi pour éviter un double ajout.
                onPressed: _enCours ? null : _ajouterRedacteur,
                child: Text(
                  _enCours ? 'Ajout en cours…' : 'Ajouter le rédacteur',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
