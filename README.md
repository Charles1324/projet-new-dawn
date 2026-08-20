# Projet New Dawn

Projet New Dawn est un prototype d'Action RPG 2D en vue du dessus développé avec Godot 4 et GDScript.

Le projet vise à terme un jeu centré sur l'exploration, le combat en temps réel et un monde vivant capable d'évoluer pendant que la partie est active. Le dépôt contient actuellement une première boucle jouable servant à tester les fondations du gameplay. Les graphismes sont encore des formes temporaires.

## État actuel du prototype

Le prototype permet actuellement de :

- déplacer le joueur au clavier ou à la manette ;
- viser indépendamment avec la souris ou le stick droit ;
- attaquer une cible et un ennemi mobile ;
- sprinter et esquiver en consommant de la stamina ;
- recevoir des dégâts, mourir et réapparaître ;
- suivre la vie et la stamina dans le HUD ;
- affronter un ennemi qui poursuit le joueur et contourne les obstacles ;
- accomplir un premier objectif simple en éliminant cet ennemi.

## Commandes

| Action | Clavier et souris | Manette Xbox |
| --- | --- | --- |
| Déplacement | `W`, `A`, `S`, `D` | Stick gauche |
| Orientation de l'attaque | Souris | Stick droit |
| Attaque | Clic gauche | `RB` |
| Sprint | Maintenir `Maj` | Maintenir `A` |
| Esquive | `Espace` | `B` |

## Lancer le projet

### Prérequis

- [Godot Engine 4.7.1](https://godotengine.org/), ou une version compatible de Godot 4.

### Installation

1. Cloner le dépôt :

   ```bash
   git clone https://github.com/Charles1324/projet-new-dawn.git
   ```

2. Ouvrir Godot.
3. Cliquer sur **Importer** et sélectionner le fichier `project.godot`.
4. Ouvrir le projet puis appuyer sur `F5` pour lancer la scène principale.

## Organisation du projet

```text
Projet New Dawn
├── Components/   Composants de gameplay réutilisables
├── Enemies/      Ennemis, scènes et scripts associés
├── Player/       Joueur, contrôles et combat
├── UI/           Interface utilisateur
├── World/        Monde de test et objectif de démonstration
└── project.godot Configuration principale du projet
```

## Direction du projet

Les prochaines étapes restent progressives : consolider la petite démo jouable, améliorer sa présentation, puis préparer proprement les fondations nécessaires à un monde systémique. Les systèmes futurs ne sont ajoutés que lorsqu'un besoin concret du prototype les justifie.

À long terme, le jeu est destiné à proposer de grandes régions explorables, des créatures et factions actives, des changements persistants et des histoires pouvant émerger des interactions entre les systèmes du monde.

## Statut

Projet personnel en développement actif. Le dépôt est actuellement privé et le prototype n'est pas une version destinée à la distribution.
