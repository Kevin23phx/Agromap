# BURKINDI AGRO MAP - Application Mobile

Application mobile Flutter pour la plateforme d'opportunités agricoles au Burkina Faso.

## 🌾 Description

BURKINDI AGRO MAP connecte les jeunes ruraux burkinabè avec des opportunités agricoles à travers une interface mobile intuitive et moderne.

## ✨ Fonctionnalités

- **Authentification** - Connexion sécurisée avec validation
- **Tableau de bord** - Statistiques et accès rapide
- **Carte des opportunités** - Visualisation et filtres interactifs
- **Détails d'annonces** - Informations complètes sur les opportunités
- **Navigation fluide** - Bottom navigation et transitions

## 🚀 Lancer l'application

```bash
# Installer les dépendances
flutter pub get

# Lancer sur Linux
flutter run -d linux

# Lancer sur Android
flutter run -d android

# Lancer sur iOS (macOS uniquement)
flutter run -d ios
```

## 🎨 Design System

- **Couleurs** : Vert (#2D5016, #4A7C2C, #5A8C3A), Orange (#E67E22), Crème (#F5F1E8)
- **Typographie** : Roboto, tailles de 12px à 28px
- **Composants** : Cards, buttons, chips, navigation

## 📂 Structure

```
lib/
├── main.dart              # Point d'entrée
├── constants/             # Design system
├── models/                # Modèles de données
├── screens/               # Écrans de l'app
├── widgets/               # Composants réutilisables
└── data/                  # Données de démonstration
```

## 📊 Données

L'application contient 12 opportunités de démonstration :
- Emplois agricoles
- Formations
- Location de matériel
- Projets ONG

## 🔧 Technologies

- **Flutter** - Framework mobile cross-platform
- **Dart** - Langage de programmation
- **Material Design 3** - Design system

## 📝 Note

Ceci est une application prototype avec des données de démonstration. Pour la production, connectez-la à une API backend réelle.

---

**Développé pour connecter les jeunes ruraux aux opportunités agricoles** 🌾
