import 'package:material_ui/material_ui.dart';

/// Boîte de dialogue de réussite. Le Future se termine à sa fermeture.
Future<void> afficherSucces(
  BuildContext context, {
  required String titre,
  required String message,
}) {
  return showDialog<void>(
    context: context,
    builder: (contexteDialogue) => AlertDialog(
      title: Text(titre),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(contexteDialogue).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

/// Message d'erreur en bas de l'écran.
void afficherErreur(BuildContext context, Object erreur) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('$erreur'),
      backgroundColor: Theme.of(context).colorScheme.error,
    ),
  );
}
