# Magazine Infos – Gestion des rédacteurs

Activité 3 (niveau approfondi) : Flutter, Firebase Firestore et architecture MVC.
Reprend la page d'accueil Magazine Infos de
[activite1](https://github.com/GPSawadogo/activite1) et y ajoute la gestion des rédacteurs.

## À faire avant le premier lancement : relier Firebase

Sans le fichier `google-services.json`, la compilation s'arrête avec
« File google-services.json is missing ».

1. Sur <https://console.firebase.google.com>, créer un projet, par exemple `activitefirebase`
   (Google Analytics n'est pas nécessaire).
2. Ouvrir **Firestore Database**, puis **Créer une base de données** : édition Standard,
   emplacement en Europe, mode test.
3. Créer la collection `redacteurs` avec un premier document (ID automatique) et deux champs
   de type string : `nom` et `specialite` (sans accent).
4. Dans la vue d'ensemble du projet, cliquer sur l'icône **Android** et saisir le nom de package :
   `com.example.activite_firebase`
5. Télécharger `google-services.json` et le placer dans `android/app/`.
6. Facultatif : coller le contenu de `firestore.rules` dans **Firestore > Règles**, puis publier.
   Le mode test expire après 30 jours.

Les fichiers Gradle sont déjà configurés.

## Lancer

```
flutter pub get
flutter run
```

Dans VS Code : choisir un émulateur en bas à droite, puis F5.

## Tester

```
flutter test
```

Les tests utilisent une base simulée en mémoire et fonctionnent sans projet Firebase.

## Architecture MVC

| Couche | Dossier | Rôle |
| --- | --- | --- |
| Model | `lib/models` | `Redacteur` : données, `fromFirestore()` et `toMap()` |
| Controller | `lib/controllers` | `RedacteurController` : seul accès à Firestore, CRUD et erreurs |
| View | `lib/views` | Accueil, ajout, liste, modification, suppression |
| Widgets | `lib/widgets` | Sections de l'accueil, champ de formulaire, messages |

`PageAccueil` crée le contrôleur et le transmet aux autres pages (injection de dépendance).

## Choix techniques

- **Versions Firebase** : `firebase_core ^4.6.0` et `cloud_firestore ^6.2.0`, celles du support de
  cours. L'énoncé cite `^3.0.0` et `^5.0.0`, plus anciennes.
- **Plugin Google Services** : sa version est déclarée dans `android/settings.gradle.kts`, là où les
  projets Flutter actuels déclarent leurs plugins, et non dans `android/build.gradle.kts`.
- **Firebase BoM** : non ajouté, car les plugins FlutterFire fixent déjà la version du SDK Android.
- **`material_ui`** : remplace `flutter/material.dart`, déprécié dans la version de Flutter installée.
