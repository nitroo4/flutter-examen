# Tontine Mobile — Frontend Flutter

Application mobile (Android/iOS) de gestion des tontines, connectée à l'API
[`tontine-backend`](../tontine-backend) (Node/Express/MongoDB).

Fonctionnalités : **Membres · Cotisations · Calendrier · Contributions · Retards · Historique**, avec authentification JWT.

---

## 1. Étapes de création du projet (déjà faites ici, pour référence)

Si tu pars de zéro (ou pour recréer ce projet sur ta machine), voici exactement les étapes suivies :

### 1.1 Prérequis
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (channel stable, ≥ 3.22 recommandé)
- Android Studio (pour le SDK Android + émulateur) et/ou Xcode (pour iOS, macOS uniquement)
- Vérifier l'installation :
```bash
flutter doctor
```
Corrige toutes les alertes (licences Android non acceptées, SDK manquant, etc.) avant de continuer.

### 1.2 Création du projet
```bash
flutter create --org com.tontine --platforms=android,ios tontine_mobile
cd tontine_mobile
```
> Ce dépôt fournit déjà l'arborescence `lib/` complète : si tu recrées le projet, copie simplement
> le contenu de `lib/`, `pubspec.yaml`, `.env` et `analysis_options.yaml` par-dessus le projet généré.

### 1.3 Ajout des dépendances
Toutes les dépendances sont déjà listées dans `pubspec.yaml` (provider, dio, go_router, etc.).
Après avoir copié/édité `pubspec.yaml` :
```bash
flutter pub get
```

### 1.4 Structure du projet

```
lib/
  main.dart                  # point d'entrée, MultiProvider + MaterialApp.router
  core/
    config/app_config.dart   # URL de l'API, timeouts
    network/api_client.dart  # client Dio + intercepteur JWT + ApiException
    router/app_router.dart   # go_router : routes + redirections auth
    theme/app_theme.dart     # couleurs, thème Material 3
    utils/                   # secure_storage.dart (token), formatters.dart
  models/                    # User, Tontine, Membre, Seance, Cotisation,
                              # Contribution, Retard, HistoriqueItem (fromJson/toJson)
  services/                  # 1 fichier par ressource API (appels Dio)
  providers/                 # 1 ChangeNotifier par ressource (état + logique d'appel)
  screens/
    auth/                    # login_screen.dart, register_screen.dart
    home/                    # home_shell.dart (bottom nav), dashboard_screen.dart
    membres/                 # liste + ajout (bottom sheet)
    calendrier/              # liste des séances + génération auto
    cotisations/             # liste + accès à l'enregistrement de paiement
    contributions/           # bottom sheet "enregistrer un paiement"
    retards/                 # liste des retards ouverts
    historique/               # journal d'évènements
    tontines/                 # création d'une tontine
  widgets/                   # StatusBadge, EmptyState, LoadingView, ErrorView
```

Flux d'une fonctionnalité : `screen -> provider (ChangeNotifier) -> service (Dio) -> API backend`.

### 1.5 Connexion au backend
Le fichier `.env` (et `core/config/app_config.dart`) définit l'URL de l'API :

```
API_BASE_URL=http://10.0.2.2:5000/api/v1
```

- `10.0.2.2` = alias vers `localhost` de ta machine, **depuis l'émulateur Android**.
- Sur un iPhone/simulateur iOS : utilise `http://localhost:5000/api/v1`.
- Sur un téléphone physique : mets l'IP locale de ta machine (ex : `http://192.168.1.20:5000/api/v1`)
  et assure-toi que le téléphone est sur le même réseau Wi-Fi.
- En production : l'URL de ton serveur déployé (HTTPS).

Tu peux aussi surcharger l'URL au moment du build sans toucher au code, via `--dart-define` (voir section Build).

Démarre d'abord le backend (`tontine-backend`) avant de lancer l'app.

---

## 2. Lancer l'application en développement

```bash
flutter pub get
flutter devices          # liste les émulateurs/téléphones détectés
flutter run               # lance sur le device sélectionné
```

Pour pointer vers une autre URL d'API sans modifier `.env` :
```bash
flutter run --dart-define=API_BASE_URL=http://192.168.1.20:5000/api/v1
```

Hot reload : touche `r` dans le terminal, hot restart : touche `R`.

---

## 3. Build de l'application

### 3.1 Android — APK (pour tester/partager facilement)
```bash
flutter build apk --release --dart-define=API_BASE_URL=https://ton-api.com/api/v1
```
Fichier généré : `build/app/outputs/flutter-apk/app-release.apk`

APK plus léger, séparé par architecture :
```bash
flutter build apk --release --split-per-abi
```

### 3.2 Android — App Bundle (pour publier sur le Play Store)
```bash
flutter build appbundle --release --dart-define=API_BASE_URL=https://ton-api.com/api/v1
```
Fichier généré : `build/app/outputs/bundle/release/app-release.aab`

Avant publication, configure la signature de l'app :
1. Génère une clé : `keytool -genkey -v -keystore ~/tontine-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias tontine`
2. Crée `android/key.properties` :
   ```
   storePassword=<mot_de_passe>
   keyPassword=<mot_de_passe>
   keyAlias=tontine
   storeFile=<chemin_absolu_vers_tontine-key.jks>
   ```
3. Référence ce fichier dans `android/app/build.gradle` (section `signingConfigs`) comme indiqué
   dans la [doc officielle Flutter](https://docs.flutter.dev/deployment/android).

### 3.3 iOS (nécessite macOS + Xcode)
```bash
flutter build ios --release --dart-define=API_BASE_URL=https://ton-api.com/api/v1
```
Puis ouvre `ios/Runner.xcworkspace` dans Xcode pour :
- configurer l'équipe de signature (Signing & Capabilities),
- archiver (`Product > Archive`),
- distribuer via TestFlight ou l'App Store.

### 3.4 Web (optionnel, si tu veux tester rapidement dans un navigateur)
```bash
flutter config --enable-web
flutter create --platforms=web .
flutter build web --dart-define=API_BASE_URL=https://ton-api.com/api/v1
```

---

## 4. Création de l'app dans les stores (mise en production)

### Android — Google Play Console
1. Crée un compte développeur sur [Google Play Console](https://play.google.com/console) (frais unique).
2. Crée une nouvelle application, renseigne nom, description, catégorie, icône, captures d'écran.
3. Renseigne la fiche "Politique de confidentialité" (obligatoire, même simple).
4. Dans "Production" (ou "Test interne" pour commencer), upload le fichier `app-release.aab`
   généré à l'étape 3.2.
5. Complète le questionnaire de classification de contenu et les infos sur la confidentialité des données.
6. Soumets pour validation (délai de quelques heures à quelques jours).

### iOS — App Store Connect
1. Compte Apple Developer Program (payant, annuel).
2. Crée l'app dans [App Store Connect](https://appstoreconnect.apple.com) (bundle ID identique à celui
   défini dans `ios/Runner.xcodeproj`, ex : `com.tontine.tontineMobile`).
3. Depuis Xcode, archive puis envoie le build (`Product > Archive > Distribute App > App Store Connect`).
4. Renseigne captures d'écran, description, politique de confidentialité dans App Store Connect.
5. Soumets pour revue Apple.

### Icône et nom de l'app
- Nom affiché : modifie `android/app/src/main/AndroidManifest.xml` (`android:label`) et
  `ios/Runner/Info.plist` (`CFBundleName`).
- Icône : place tes images dans `assets/images/`, puis utilise le package
  [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons) pour générer
  automatiquement toutes les tailles requises (Android/iOS) :
  ```bash
  flutter pub add --dev flutter_launcher_icons
  flutter pub run flutter_launcher_icons
  ```

---

## 5. Comptes de test

Utilise `/register` dans l'app (écran "Créer un compte") pour créer ton premier utilisateur — il
correspond à l'endpoint `POST /auth/register` du backend. Une fois connecté, crée ta première
tontine via le bouton "+" de l'écran d'accueil, ajoute des membres, puis génère le calendrier
depuis l'onglet Calendrier (icône ↻ en haut à droite) pour faire apparaître les cotisations.
