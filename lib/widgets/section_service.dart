import 'package:material_ui/material_ui.dart';

/// Images des rubriques du magazine.
class SectionService extends StatelessWidget {
  const SectionService({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 10, 20, 20),
      child: Row(
        children: [
          Expanded(child: _ImageRubrique('assets/images/rubrique1.jpg')),
          SizedBox(width: 15),
          Expanded(child: _ImageRubrique('assets/images/rubrique2.jpg')),
        ],
      ),
    );
  }
}

class _ImageRubrique extends StatelessWidget {
  final String chemin;

  const _ImageRubrique(this.chemin);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      // cacheWidth : décode l'image en taille réduite pour limiter la mémoire.
      child: Image.asset(
        chemin,
        height: 110,
        fit: BoxFit.cover,
        cacheWidth: 600,
      ),
    );
  }
}
