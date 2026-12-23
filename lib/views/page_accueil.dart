import 'package:material_ui/material_ui.dart';

import '../controllers/redacteur_controller.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_titre.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

/// Page d'accueil du magazine, avec le menu de navigation (Drawer).
///
/// Le contrôleur est instancié ici puis transmis aux pages de destination
/// (injection de dépendance).
class PageAccueil extends StatelessWidget {
  final RedacteurController controller;

  PageAccueil({super.key, RedacteurController? controller})
    : controller = controller ?? RedacteurController();

  void _ouvrir(BuildContext context, Widget page) {
    Navigator.of(context).pop(); // Referme le Drawer.
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (context) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Magazine Infos')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.pink),
              child: Text(
                'Magazine Infos',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () =>
                  _ouvrir(context, AjoutRedacteurPage(controller: controller)),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Informations des Rédacteurs'),
              onTap: () =>
                  _ouvrir(context, RedacteurInfoPage(controller: controller)),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              'assets/images/magazineInfo.jpg',
              height: 220,
              fit: BoxFit.cover,
              cacheWidth: 1080,
            ),
            const SectionTitre(),
            const SectionTexte(),
            const SectionIcone(),
            const SectionService(),
          ],
        ),
      ),
    );
  }
}
