# WeLoveS4P / WeAreEnib

Application iOS de découverte du personnel de l'ENIB avec système de scan QR code.

## Fonctionnalités

- 📱 Interface SwiftUI moderne
- 📸 Scanner QR code pour découvrir les profils
- 💾 Persistence avec Core Data
- 🔥 Backend Firebase
- 👥 Galerie de profils avec personnages fictifs

## Configuration

### Prérequis

- Xcode 15.0+
- iOS 17.0+
- Compte Firebase (gratuit)

### Installation

1. Cloner le repository
```bash
git clone [votre-url-github]
cd WeLoveS4P
```

2. Configurer Firebase
   - Créez un projet sur [Firebase Console](https://console.firebase.google.com/)
   - Téléchargez le fichier `GoogleService-Info.plist`
   - Renommez `GoogleService-Info.plist.example` en `GoogleService-Info.plist`
   - Remplacez les valeurs par celles de votre projet Firebase

3. Ouvrir le projet dans Xcode
```bash
open WeAreEnib.xcodeproj
```

4. Compiler et lancer sur votre appareil ou simulateur

## Structure du projet

- `People.swift` - Modèle de données avec liste de personnages
- `Scanner.swift` - Implémentation du scanner QR code
- `Main_page.swift` - Interface principale avec grille de profils
- `People_information.swift` - Détails d'une personne
- `WeAreEnibApp.swift` - Point d'entrée de l'application

## Technologies utilisées

- **SwiftUI** - Framework UI déclaratif
- **Core Data** - Persistence locale
- **Firebase** - Backend et analytics
- **AVFoundation** - Scanner QR code avec caméra

## Permissions requises

L'application nécessite l'accès à la caméra pour scanner les QR codes.

## Auteur

Créé par Charles - Mai 2024
