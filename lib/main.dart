import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import 'views/page_accueil.dart';

Future<void> main() async {
  // Obligatoire avant tout appel natif, dont l'initialisation de Firebase.
  WidgetsFlutterBinding.ensureInitialized();
  // Lit la configuration issue de android/app/google-services.json.
  await Firebase.initializeApp();
  runApp(const MonApplication());
}

/// Widget racine : thème général et page de démarrage.
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.pink,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: PageAccueil(),
    );
  }
}
