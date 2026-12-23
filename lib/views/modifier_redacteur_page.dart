import 'package:material_ui/material_ui.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../widgets/champ_redacteur.dart';
import '../widgets/messages.dart';

/// Formulaire de modification, prérempli avec les données du rédacteur.
class ModifierRedacteurPage extends StatefulWidget {
  final Redacteur redacteur;
  final RedacteurController controller;

  const ModifierRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });

  @override
  State<ModifierRedacteurPage> createState() => _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState extends State<ModifierRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomController;
  late final TextEditingController _specialiteController;
  bool _enCours = false;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.redacteur.nom);
    _specialiteController = TextEditingController(
      text: widget.redacteur.specialite,
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  Future<void> _enregistrerModifications() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _enCours = true);
    try {
      await widget.controller.modifierRedacteur(
        widget.redacteur.id,
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) return;
      await afficherSucces(
        context,
        titre: 'Succès',
        message: 'Rédacteur modifié avec succès !',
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
      appBar: AppBar(title: const Text('Modifier le Rédacteur')),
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
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.black,
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: _enCours ? null : _enregistrerModifications,
                child: Text(
                  _enCours
                      ? 'Enregistrement en cours…'
                      : 'Enregistrer les modifications',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
