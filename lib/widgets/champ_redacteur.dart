import 'package:material_ui/material_ui.dart';

/// Champ de formulaire obligatoire, commun à l'ajout et à la modification.
class ChampRedacteur extends StatelessWidget {
  final TextEditingController controller;
  final String etiquette;
  final IconData icone;
  final String messageSiVide;

  const ChampRedacteur({
    super.key,
    required this.controller,
    required this.etiquette,
    required this.icone,
    required this.messageSiVide,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      // Le message d'erreur disparaît dès que l'utilisateur corrige le champ.
      autovalidateMode: AutovalidateMode.onUserInteraction,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(
        labelText: etiquette,
        prefixIcon: Icon(icone),
        border: const OutlineInputBorder(),
      ),
      validator: (valeur) =>
          valeur == null || valeur.trim().isEmpty ? messageSiVide : null,
    );
  }
}
