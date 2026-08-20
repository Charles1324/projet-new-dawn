# Architecture — Projet New Dawn

Ce document décrit l’architecture réellement présente dans le prototype. Il ne constitue pas une architecture cible complète pour le jeu final.

## Socle technique

- Godot 4.7 avec GDScript.
- Jeu 2D top-down.
- `World/world.tscn` comme scène principale.
- `CharacterBody2D` en mode `FLOATING` pour le joueur et les ennemis mobiles.
- Actions de l’Input Map pour conserver le support clavier, souris et manette.

## Organisation actuelle

```text
Components/  Composants de gameplay réutilisables
Enemies/     Ennemis, scènes et scripts associés
Player/      Joueur, contrôles et combat
UI/          Interface utilisateur
World/       Monde de test et objectif de démonstration
```

Les scripts propres à un domaine se trouvent dans son sous-dossier `Scripts/`. Les fichiers `.uid` suivent leurs scripts.

## Responsabilités

### Player

`Player/player.tscn` et `Player/Scripts/player.gd` gèrent actuellement :

- déplacement et orientation de l’attaque ;
- attaque de base ;
- sprint, stamina et esquive ;
- réception des dégâts ;
- mort et réapparition locale ;
- signaux nécessaires au HUD.

Cette concentration reste acceptable pour le prototype. Réévaluer cette responsabilité avant d’ajouter plusieurs armes, compétences, blocage, parade ou effets d’état.

### HealthComponent

`Components/health_component.tscn` et son script centralisent :

- la vie maximale et actuelle ;
- l’application des dégâts ;
- la réinitialisation de la vie ;
- les signaux `damaged`, `health_changed` et `died`.

Les réactions visuelles, la mort et la suppression restent dans le script de l’entité concernée.

### Enemies

`TargetDummy` valide la réception de dégâts et la composition avec `HealthComponent`.

`Chaser` gère une IA locale simple : détection, poursuite par `NavigationAgent2D`, arrêt, attaque répétée et défaite. Sa cible est assignée explicitement par un `NodePath` depuis `World`.

### UI

`PlayerHUD` observe les signaux du joueur et de son `HealthComponent`. Il affiche la vie, la stamina et le texte du premier objectif sans posséder leur logique.

### World

`World/world.tscn` assemble le terrain temporaire, les collisions, la navigation, le joueur, les ennemis, le HUD et l’objectif.

`DemoObjective` représente uniquement le premier objectif de démonstration. Il ne doit pas devenir progressivement un gestionnaire universel de quêtes.

## Principes architecturaux actuels

- Préférer la composition lorsque plusieurs entités partagent réellement une responsabilité.
- Utiliser les signaux pour communiquer un changement d’état sans transférer la responsabilité.
- Exposer dans l’Inspecteur les valeurs destinées à être ajustées.
- Garder les dépendances entre scènes explicites et limitées.
- Éviter les singletons, Managers et abstractions sans besoin concret.
- Garder le rendu temporaire séparé de la logique lorsque cela apporte une valeur réelle.
- Faire évoluer l’architecture à partir de besoins validés par le prototype.

## Navigation

Le `NavigationPolygon` manuel de la scène de test est acceptable pour le prototype.

Pour les véritables cartes :

- produire autant que possible la navigation depuis les collisions pertinentes ;
- sélectionner les obstacles avec des couches ou groupes adaptés ;
- utiliser plusieurs régions cohérentes pour les secteurs d’une grande région ;
- prévoir des frontières navigables propres entre secteurs voisins ;
- dimensionner la marge selon le rayon réel des agents ;
- ne pas recalculer toute une carte pour chaque obstacle temporaire.

Ne pas construire ce système avant que la première véritable carte en ait besoin.

## Limites connues

- Les visuels sont des formes temporaires.
- `player.gd` devra être réévalué si ses responsabilités augmentent fortement.
- Le `Chaser` suppose actuellement que sa cible expose `is_dead` et `take_damage()`.
- L’objectif dépend directement du `Chaser` de la scène de test.
- La navigation est précalculée directement dans `world.tscn`.
- Aucun test Godot automatisé ne peut actuellement être exécuté depuis le terminal.

Ces limites ne justifient pas encore une restructuration générale.
