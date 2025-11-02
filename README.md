 README – Application Météo (Activité 4 DCLIC)
Description
Cette application Flutter permet aux utilisateurs de consulter les prévisions météorologiques en temps réel pour n’importe quelle ville. Elle utilise l’API OpenWeatherMap pour récupérer les données météo et les affiche dans une interface simple et intuitive.

Fonctionnalités
  - Recherche météo par nom de ville
  - Affichage de la température, des conditions météo, de l’humidité, etc.
  - Connexion à l’API OpenWeatherMap
  - Interface responsive avec dégradé de fond
  - Indicateur de chargement pendant la récupération des données
  - Architecture modulaire avec séparation des widgets

📂 Structure du projet
Code
lib/
├── main.dart
├── screens/
│   └── prevision_interface.dart
├── widgets/
│   └── donnees_meteos.dart
🚀 Installation
Cloner le projet

bash
git clone https://github.com/ton-utilisateur/activite4dclic.git
cd activite4dclic
Installer les dépendances

bash
flutter pub get
Lancer l’application

bash
flutter run
🔐 Configuration API
L’application utilise l’API OpenWeatherMap. Pour fonctionner :

Crée un compte sur https://openweathermap.org

Récupère ta clé API

Remplace la valeur dans prevision_interface.dart :

dart
const String apiKey = 'TON_API_KEY_ICI';
📸 Capture d’écran
(Tu peux ajouter une image ici si tu veux illustrer l’interface)

👨‍💻 Auteur
Nom : NAMBO Adji

Projet : Activité 4 – DCLIC Développement Mobile


📄 Licence
Ce projet est réalisé dans le cadre d’un exercice pédagogique. Tu peux le réutiliser, le modifier ou l’améliorer librement.