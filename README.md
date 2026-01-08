# BURKINDI AGRO MAP

**Plateforme d'emploi et d'opportunités agricoles au service des jeunes ruraux du Burkina Faso**

![BURKINDI AGRO MAP](docs/uploaded_image_3_1767902395957.jpg)

---

## 📋 À propos

BURKINDI AGRO MAP est une plateforme web mobile destinée à connecter les jeunes ruraux burkinabè avec des opportunités agricoles. La plateforme facilite l'accès à l'emploi agricole, propose des formations pratiques et permet le partage de matériel agricole.

### Objectifs

- 🌾 Faciliter l'accès à l'emploi agricole
- 🎓 Proposer des formations pratiques
- 🚜 Permettre le partage de matériel agricole
- 🤝 Connecter les acteurs du secteur agricole

---

## ✨ Fonctionnalités

### 🗺️ Carte des opportunités
- Visualisation géographique des emplois et projets
- Filtres par type (Fermes, Offres, Projets ONG)
- Marqueurs interactifs sur la carte

### 💼 Annonces agricoles
- Offres d'emploi agricoles
- Annonces de marché
- Opportunités de partenariat
- Détails complets des postes

### 🎓 Mini-formations
- Gestion de ferme
- Gestion financière agricole
- Agriculture durable
- Suivi de progression personnalisé

### 🚜 Matériel partagé
- Catalogue d'équipement disponible
- Système de réservation
- Localisation par coopérative

---

## 🚀 Démarrage rapide

### Prérequis

- Python 3 (pour le serveur local)
- Navigateur web moderne

### Installation

```bash
# Cloner ou télécharger le projet
cd /home/oem/Desktop/Agromap

# Lancer le serveur local
python3 -m http.server 8000
```

### Accès

Ouvrir dans votre navigateur:
```
http://localhost:8000
```

---

## 🎨 Design System

### Palette de couleurs

```css
/* Couleurs principales */
--color-primary-dark: #2D5016;    /* Vert foncé */
--color-primary-medium: #4A7C2C;  /* Vert moyen */
--color-primary-light: #5A8C3A;   /* Vert action */
--color-accent-orange: #E67E22;   /* Orange accent */

/* Couleurs neutres */
--color-cream: #F5F1E8;           /* Fond crème */
--color-white: #FFFFFF;           /* Blanc */
```

### Typographie

- **Principale**: System Font (San Francisco / Roboto)
- **Échelle**: 28px (H1) → 12px (Small)
- **Poids**: Regular (400), Semi-Bold (600), Bold (700)

---

## 📱 Écrans

1. **Landing Page** - Page d'accueil avec hero section
2. **Créer un compte** - Formulaire d'inscription
3. **Connexion** - Formulaire de connexion
4. **Accueil (Dashboard)** - Tableau de bord principal
5. **Carte des opportunités** - Vue cartographique interactive
6. **Annonces agricoles** - Liste des offres d'emploi
7. **Détails de l'annonce** - Page détaillée d'un emploi
8. **Mini-formations** - Catalogue de formations
9. **Matériel partagé** - Système de partage d'équipement

---

## 🛠️ Technologies

- **HTML5** - Structure sémantique
- **CSS3** - Design system moderne
  - Custom Properties (variables CSS)
  - Flexbox & Grid
  - Animations CSS
- **Vanilla JavaScript** - Logique applicative
  - Navigation SPA
  - Gestion de formulaires
  - Interactions utilisateur

---

## 📂 Structure du projet

```
Agromap/
├── index.html          # Application principale
├── styles.css          # Système de design complet
├── app.js              # Logique interactive
├── docs/               # Images de référence
│   ├── uploaded_image_*.jpg
│   ├── hero_landing_*.png
│   └── hero_dashboard_*.png
└── README.md           # Ce fichier
```

---

## 🎯 Utilisation

### Navigation

- Utilisez les boutons **Créer un compte** ou **Se connecter** depuis la page d'accueil
- Naviguez entre les sections via le **menu du bas** (bottom navigation)
- Utilisez le bouton **retour (←)** pour revenir à l'écran précédent

### Fonctionnalités interactives

- **Recherche**: Barre de recherche sur la carte des opportunités
- **Filtres**: Chips cliquables pour filtrer le contenu
- **Tabs**: Onglets pour basculer entre catégories
- **Cartes**: Cliquez sur les cartes pour accéder aux détails

---

## 🌟 Caractéristiques techniques

### Performance

- ✅ Application légère (~2700 lignes de code)
- ✅ Pas de dépendances externes
- ✅ Transitions fluides à 60fps
- ✅ Mobile-first et responsive

### Accessibilité

- ✅ HTML sémantique
- ✅ Labels de formulaire appropriés
- ✅ Contraste de couleurs conforme
- ✅ Navigation au clavier

### Responsive Design

- 📱 Mobile: 375px - 428px
- 📱 Tablet: 768px - 1024px
- 💻 Desktop: 1280px+

---

## 📸 Captures d'écran

Consultez le dossier `docs/` pour les maquettes originales et les images de référence.

---

## 🔮 Évolutions futures

### Phase 2 - Backend

- [ ] API REST pour les données
- [ ] Authentification utilisateur
- [ ] Base de données (PostgreSQL)
- [ ] Stockage de fichiers (images, PDF)

### Phase 3 - Fonctionnalités avancées

- [ ] Intégration carte réelle (Google Maps / Mapbox)
- [ ] Système de messagerie
- [ ] Notifications push
- [ ] Application mobile (React Native / Flutter)

### Phase 4 - Analytics

- [ ] Suivi des candidatures
- [ ] Statistiques d'utilisation
- [ ] Tableaux de bord administrateur

---

## 👥 Public cible

- Jeunes ruraux burkinabè
- Agriculteurs
- Coopératives agricoles
- ONGs du secteur agricole
- Entreprises agroalimentaires

---

## 📄 Licence

© 2026 BURKINDI AGRO MAP - Tous droits réservés

---

## 🤝 Contribution

Pour contribuer au projet:

1. Fork le projet
2. Créez une branche pour votre fonctionnalité
3. Committez vos changements
4. Pushez vers la branche
5. Ouvrez une Pull Request

---

## 📞 Contact

Pour toute question ou suggestion concernant BURKINDI AGRO MAP, n'hésitez pas à nous contacter.

---

**Connectant les jeunes ruraux aux opportunités agricoles** 🌾
