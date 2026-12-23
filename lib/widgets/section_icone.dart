import 'package:material_ui/material_ui.dart';

/// Icônes de contact du magazine : Tel, Mail et Partage.
class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _IconeEtiquette(icone: Icons.phone, etiquette: 'TEL'),
          _IconeEtiquette(icone: Icons.email, etiquette: 'MAIL'),
          _IconeEtiquette(icone: Icons.share, etiquette: 'PARTAGE'),
        ],
      ),
    );
  }
}

class _IconeEtiquette extends StatelessWidget {
  final IconData icone;
  final String etiquette;

  const _IconeEtiquette({required this.icone, required this.etiquette});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icone, color: Colors.pink),
        const SizedBox(height: 6),
        Text(
          etiquette,
          style: const TextStyle(
            color: Colors.pink,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
