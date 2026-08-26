# PROJECT_STATUS.md — Projet New Dawn

Dernière mise à jour : 2026-08-26

## Étape actuelle

Consolidation de la première boucle jouable et de la lisibilité du combat.

La première boucle jouable, l’audit en lecture seule, la documentation v2, le premier ennemi animé, les impacts synchronisés des attaques, les priorités de visée à la manette, les premiers retours audiovisuels du combat et le tri visuel selon l’axe Y sont validés. La prochaine petite étape de gameplay doit être choisie avant de poursuivre le développement.

## Terminé

### Configuration du projet

- Projet Godot 4 configuré pour un jeu 2D.
- `World/world.tscn` définie comme scène principale.
- Actions de déplacement configurées :
  - `move_up` : W + stick gauche haut ;
  - `move_down` : S + stick gauche bas ;
  - `move_left` : A + stick gauche gauche ;
  - `move_right` : D + stick gauche droite.
- Action `attack` configurée pour le clic gauche de la souris.
- Action `controller_attack` configurée pour R1/RB sur manette.

### Joueur

- Scène `Player/player.tscn`.
- Déplacement top-down à quatre directions.
- Support clavier et manette.
- Vitesse modifiable dans l’Inspecteur.
- Collision avec le monde.
- Caméra suivant le joueur.
- Zone d’attaque orientée vers la souris.
- Personnage temporaire animé à l’épée depuis le pack de prototype.
- Animations directionnelles de repos, marche et course.
- Animations directionnelles d’attaque immobile, en marche et en course.
- Nombre d’images détecté automatiquement pour chaque ligne des feuilles d’animation.
- Animation d’attaque orientée vers la souris ou le stick droit indépendamment du déplacement.
- Ancien indicateur rouge d’attaque retiré après validation des animations.
- Dégâts d’attaque configurables.
- Zone d’attaque ajustée à 39 × 40 pixels et positionnée à 39,5 pixels du joueur.
- Zone d’attaque activée pendant 0,15 seconde seulement à l’image d’impact de l’animation.
- Impact de l’attaque immobile synchronisé avec l’image 4.
- Impact de l’attaque en marche synchronisé avec l’image 2.
- Impact de l’attaque en course synchronisé avec l’image 4.
- Nouvelle attaque bloquée tant que l’animation précédente n’est pas terminée.
- Synchronisation des attaques immobile, en marche et en course validée en jeu.
- 5 points de vie grâce à `HealthComponent`.
- Fonction `take_damage()` compatible avec les dégâts futurs.
- Flash rouge du personnage lorsqu’il reçoit des dégâts.
- Déplacement et attaque retestés avec succès après l’ajout du composant.
- Réception des dégâts et flash rouge validés en jeu.
- Mort déclenchée lorsque la vie atteint zéro.
- Déplacement et attaque désactivés après la mort.
- Attaque en cours interrompue après la mort.
- Personnage grisé comme retour visuel temporaire lors de la mort.
- Réapparition automatique après 2 secondes.
- Retour à la position initiale sans recharger le monde.
- Restauration des 5 points de vie, de la couleur et des contrôles.
- Deux cycles consécutifs de mort et réapparition validés en jeu.
- Stamina maximale de 100 points.
- Sprint maintenu avec `Maj` au clavier et `A` sur manette Xbox.
- Vitesse de sprint de 450 pixels par seconde.
- Consommation de 30 points de stamina par seconde pendant le sprint.
- Régénération de 20 points de stamina par seconde après relâchement du sprint.
- Sprint et régénération de stamina validés au clavier et à la manette.
- Esquive avec `Espace` au clavier et `B` sur manette Xbox.
- Esquive consommant 25 points de stamina.
- Direction d’esquive verrouillée pendant 0,2 seconde.
- Invulnérabilité temporaire pendant l’esquive.
- Esquive, coût, récupération et invulnérabilité validés en jeu.
- HUD minimal affichant la vie au-dessus de la stamina dans le coin supérieur gauche.
- Barres de vie et de stamina synchronisées et validées en jeu.
- Collision du joueur ajustée à 26 × 23 pixels et décalée de 18 pixels vers ses pieds.
- Mode de mouvement `FLOATING` validé pour des collisions top-down identiques dans les quatre directions.
- Problème de contact persistant sous le `Chaser` corrigé et validé en jeu.
- L’attaque du joueur ignore son propre corps.
- Désactivation différée de l’`AttackArea` à la mort, sans erreur pendant les signaux physiques.
- Orientation de l’attaque avec le stick droit de la manette Xbox.
- Déplacement au stick gauche et visée indépendante au stick droit validés en jeu.
- Visée à la souris conservée lorsque le stick droit est au repos.
- Avec R1/RB, priorité de visée donnée au stick droit, puis au stick gauche lorsqu’il est le seul stick dirigé.
- Avec R1/RB et les deux sticks au repos, attaque dans la dernière direction de déplacement.
- Priorités de visée de l’attaque à la manette validées en jeu.
- Légère secousse de caméra lorsqu’une attaque touche une cible.
- Secousse de caméra plus forte lorsque le joueur reçoit des dégâts.
- Intensités et durée des secousses ajustables dans l’Inspecteur.
- Secousses de caméra validées en jeu.
- Son temporaire de mouvement d’épée joué au lancement de chaque attaque.
- Son temporaire d’impact joué uniquement lorsqu’une attaque touche une cible.
- Sons procéduraux du prototype isolés et documentés dans `Assets/Prototype/Audio/Generated/`.
- Premiers retours sonores du combat validés comme placeholders du prototype.

### Monde de test

- Scène `World/world.tscn`.
- Terrain temporaire de 2000 × 2000 pixels.
- Quatre limites physiques.
- Joueur instancié.
- Cible d’entraînement instanciée.
- Premier ennemi mobile instancié.
- Quatre obstacles temporaires ajoutés pour structurer les tests de déplacement et de collision.
- Surface navigable précalculée autour des quatre obstacles temporaires.
- Tri visuel dynamique selon l’axe Y activé pour le joueur, la cible, le `Chaser` et les obstacles.
- Terrain conservé derrière les éléments de gameplay avec un `z_index` dédié.
- Passage du joueur et du `Chaser` devant et derrière les obstacles validé en jeu.

### Cible d’entraînement

- Scène `Enemies/target_dummy.tscn`.
- Collision avec le joueur.
- 3 points de vie.
- Flash blanc lorsqu’elle reçoit un coup.
- Destruction après trois attaques.

### Composants partagés

- Scène `Components/health_component.tscn`.
- Script `Components/Scripts/health_component.gd`.
- Gestion réutilisable de la vie maximale et actuelle.
- Signaux `damaged` et `died`.
- Composant validé sur `TargetDummy` et `Chaser`.

### Premier ennemi mobile

- Scène `Enemies/chaser.tscn`.
- Script de poursuite créé.
- Vitesse : 100 pixels par seconde.
- Distance de détection : 350 pixels.
- Distance d’arrêt : 32 pixels.
- Référence au joueur assignée depuis la scène `World`.
- Détection, poursuite et arrêt retestés avec succès après la réorganisation de `Enemies`.
- 3 points de vie grâce à `HealthComponent`.
- Flash blanc lorsqu’il reçoit un coup.
- Apparence temporaire remplacée par le Slime 1 vert et bleu du pack de prototype.
- Animations directionnelles de repos, marche, attaque, blessure et mort.
- Animation de blessure interrompant l’attaque en préparation.
- Animation de mort jouée avant la suppression du slime.
- Destruction après trois attaques.
- Collision physique ajustée à 22 × 22 pixels pour correspondre à la taille du slime.
- Zone d’attaque circulaire d’un rayon de 42 pixels.
- Entrée dans la zone lançant l’animation d’attaque sans infliger de dégât immédiat.
- Impact synchronisé avec l’image 6 de l’animation d’attaque.
- Un seul dégât par animation d’attaque.
- Dégât évité lorsque le joueur quitte la zone ou esquive avant l’image d’impact.
- Délai de récupération de 1 seconde après l’animation avant l’attaque suivante.
- Cycle d’attaque lisible et évitable validé en jeu.
- Navigation avec `NavigationAgent2D` autour des obstacles.
- Surface navigable conservant une marge de 28 pixels héritée de l’ancienne collision de 40 × 40 pixels.
- Tolérance de 12 pixels pour atteindre les points du chemin.
- Contournement des coins et reprise de la poursuite validés en jeu.
- Portée d’attaque et distance d’arrêt ajustées à la collision positionnée aux pieds du joueur.
- Approche et dégâts du `Chaser` validés dans les quatre directions.

### Premier objectif de démonstration

- Node `DemoObjective` avec un script dédié.
- Affichage de l’objectif demandant de vaincre le `Chaser`.
- Signal `defeated` émis par le `Chaser` avant sa suppression.
- Affichage de `Objectif accompli !` après sa défaite.
- Première boucle de démonstration validée en jeu.

### Architecture

- Organisation principale par domaine :
  - `Player/`
  - `Enemies/`
  - `World/`
  - `Items/`
  - `UI/`
  - `Assets/`
  - `Components/`
- Les domaines `Player` et `Enemies` utilisent actuellement :
  - `Animations/`
  - `Assets/`
  - `Scripts/`
  - scènes principales à la racine du domaine.
- Les scripts et leurs fichiers `.uid` sont déplacés ensemble.

### Contrôle de version

- Dépôt Git initialisé à la racine du projet.
- Fichiers générés dans `.godot/` ignorés.
- Premier commit stable du prototype créé après validation de la boucle jouable.
- Dépôt privé publié sur GitHub et branche locale `master` reliée à `origin/master`.
- `README.md` ajouté pour présenter le prototype, ses commandes et son installation.
- PNG et licences utiles du pack d’assets de prototype conservés dans Git.
- Sources lourdes et métadonnées du pack (`PSD`, Aseprite, anciens `.import` et fichiers macOS) ignorées sans être supprimées localement.

### Documentation v2

- Audit en lecture seule de l’architecture réelle terminé.
- `AGENTS.md` restructuré en version 2 et recentré sur les règles de collaboration et de développement.
- `Docs/ARCHITECTURE.md` créé pour décrire l’architecture réelle et ses limites.
- `Docs/GAME_DESIGN.md` créé pour regrouper la vision de gameplay confirmée.
- `Docs/WORLD_SIMULATION.md` créé pour isoler les fondations futures du monde systémique.
- `Docs/GAME_DESIGN.md` complété avec les décisions détaillées concernant l’exploration, la carte, les PNJ, les quêtes, la sauvegarde, le contenu de haut niveau et la fondation narrative.
- `Docs/WORLD_SIMULATION.md` complété avec les décisions détaillées concernant les pressions, migrations, capacités des zones, factions, information, historique, outils de simulation, tests et premier vertical slice systémique.
- Organisation documentaire relue et validée par l’utilisateur.
- Développement du Monde Vivant maintenu derrière un seuil et une validation explicite.

## En cours

- Choisir la prochaine petite étape de consolidation après la validation du tri visuel selon l’axe Y.

## Prochaine étape prévue

- définir avec l’utilisateur la prochaine priorité de la première démo ;
- développer cette priorité par une petite étape testable avant de poursuivre.

## Fonctionnalités prévues plus tard

- Animations des futurs types d’ennemis.
- Animation dédiée à l’esquive pour remplacer l’animation de course utilisée temporairement.
- Sons définitifs destinés à remplacer les WAV procéduraux du prototype.
- Visuels définitifs ou temporaires plus élaborés.
- Obstacles et carte plus structurée.
- Plusieurs types d’ennemis.
- Interactions simples.
- Transitions entre zones.
- Inventaire et équipement.
- Quêtes et progression du monde.
- Sauvegarde.

## Décisions techniques importantes

- Utiliser Godot 4 et GDScript.
- Utiliser `CharacterBody2D` pour le joueur et les ennemis mobiles.
- Utiliser le mode de mouvement `FLOATING` des `CharacterBody2D` pour les déplacements top-down.
- Utiliser les actions Input Map plutôt que lire directement les périphériques.
- Conserver le support clavier et manette.
- Séparer les actions d’attaque souris et manette lorsque leur logique de visée diffère.
- Pour l’attaque avec R1/RB, utiliser le stick droit en priorité, puis le stick gauche, puis la dernière direction de déplacement.
- Utiliser `Input.get_vector()` pour normaliser le déplacement diagonal.
- Exposer dans l’Inspecteur les valeurs destinées à être ajustées.
- Utiliser une `Area2D` pour la zone d’attaque du joueur.
- Utiliser `take_damage()` comme interface minimale pour recevoir des dégâts.
- Utiliser la composition avec un `HealthComponent` partagé pour les entités possédant de la vie.
- Garder les réactions visuelles et la suppression dans le script propre à chaque personnage.
- Utiliser les signaux `damaged` et `died` pour communiquer les changements de vie.
- Séparer la zone d’attaque physique du corps de l’ennemi.
- Contrôler les dégâts répétés avec un `Timer`.
- Synchroniser les dégâts d’une attaque ennemie avec l’image d’impact de son animation.
- Synchroniser l’activation de la zone d’attaque du joueur avec une image propre à chaque animation.
- Empêcher une nouvelle attaque du joueur de remplacer une animation d’attaque encore en cours.
- Déclencher une légère secousse de caméra uniquement lorsqu’une attaque touche une cible et une secousse plus forte lorsque le joueur subit des dégâts.
- Isoler les sons temporaires générés dans `Assets/Prototype/Audio/Generated/` avec le préfixe `prototype_` et une documentation dédiée afin de faciliter leur remplacement futur.
- Utiliser une minuterie à déclenchement unique pour la récupération entre les attaques du `Chaser`.
- Utiliser un état `is_dead` pour bloquer le déplacement et l’attaque du joueur après sa mort.
- Utiliser les actions Input Map `sprint` et `dodge` pour conserver le support clavier et manette.
- Garder temporairement la stamina dans le script du joueur tant que sa complexité reste faible.
- Utiliser un état `is_dodging` pour verrouiller la direction et ignorer les dégâts pendant l’esquive.
- Utiliser des signaux pour synchroniser le HUD sans lui confier la logique de vie ou de stamina.
- Utiliser un `CanvasLayer` afin que le HUD reste fixe pendant les déplacements de la caméra.
- Arrêter le Tween de dégâts avant d’appliquer le retour visuel de mort.
- Réinitialiser localement le joueur après sa mort sans recharger la scène `World`.
- Assigner explicitement la cible du `Chaser` depuis la scène `World`.
- Utiliser un `NodePath` exporté puis résolu avec `get_node_or_null()` lorsqu’une scène instanciée doit référencer un Node extérieur.
- Utiliser `NavigationRegion2D`, `NavigationPolygon` et `NavigationAgent2D` pour le calcul de chemin local autour des obstacles.
- Réserver le détourage manuel actuel au prototype ; pour les grandes cartes futures, privilégier le précalcul depuis les collisions et plusieurs régions de navigation adaptées aux secteurs.
- Activer le tri Y sur les groupes visuels concernés et placer l’origine des futurs décors à leur base pour obtenir un ordre d’affichage cohérent avec leur position au sol.
- Conserver le terrain sur un `z_index` inférieur afin qu’il ne participe pas au tri des personnages et des obstacles.
- Utiliser un Node `DemoObjective` dédié au premier objectif plutôt qu’un `QuestManager` global prématuré.
- Éviter les Managers, singletons et abstractions prématurées.
- Suivre l’architecture existante avant de proposer une organisation différente.
- Travailler par petites étapes testées séparément.
- Fermer les scènes Godot avant une modification externe lorsqu’un risque d’écrasement existe.
- Relire sur disque tous les fichiers modifiés avant d’annoncer une modification terminée.

## Problèmes connus et éléments à vérifier

- La cible d’entraînement, les obstacles et le terrain utilisent encore des formes temporaires.
- Le `NavigationAgent2D` du `Chaser` conserve un rayon de 20 pixels et la surface navigable une marge de 28 pixels malgré sa collision physique réduite à 22 × 22 pixels ; cet espace supplémentaire fonctionne actuellement, mais devra être réévalué si le passage près des obstacles paraît trop large.
- Aucun test automatique Godot ne peut actuellement être lancé depuis le terminal.
- Les dossiers vides ne sont pas conservés par Git sans fichier de suivi.
- Les sons de combat actuels sont des placeholders procéduraux conçus uniquement pour le prototype et devront être remplacés par des sons définitifs.
