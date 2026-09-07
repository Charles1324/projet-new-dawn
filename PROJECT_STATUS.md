# PROJECT_STATUS.md — Projet New Dawn

Dernière mise à jour : 2026-09-07

## Étape actuelle

Premier inventaire minimal, utilisation, détails d’objet et dépôt d’une unité validés. Choix de quantité à déposer implémenté, à tester en jeu.

La première boucle jouable, la première boucle complète de quête, sa récompense, le texte progressif des dialogues et les premières interactions sont validés. Le joueur peut maintenant ramasser une Herbe médicinale, la stocker dans un inventaire limité avec gestion des piles et consulter son contenu dans une fenêtre simple.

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
- Action `interact` configurée pour `E` au clavier et `X` sur manette Xbox.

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
- Script `Components/Scripts/interaction_controller.gd` ajouté au joueur.
- Enregistrement des objets interactifs actuellement à portée.
- Sélection automatique de l’interaction la plus proche.
- Une seule écoute de l’action `interact` pour éviter les déclenchements multiples.
- Délai anti-spam commun de 0,25 seconde et répétitions automatiques du clavier ignorées.
- Affichage limité au message de l’interaction sélectionnée.
- PNJ et panneau migrés vers cette sélection centralisée et validés en jeu.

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
- Léger recul du `Chaser` à l’opposé du joueur lorsqu’il reçoit un dégât non mortel.
- Vitesse de recul de 180 pixels par seconde pendant 0,12 seconde, ajustable dans l’Inspecteur.
- Déplacement du recul avec `move_and_slide()` afin de conserver les collisions physiques.
- Recul retesté depuis plusieurs directions et validé en jeu.

### Premier PNJ et interaction

- Scène `NPCs/quest_giver.tscn`.
- Script `NPCs/Scripts/quest_giver.gd`.
- Apparence temporaire utilisant le personnage sans arme du pack de prototype.
- PNJ immobile avec une collision physique.
- `Area2D` détectant la proximité du joueur.
- Rayon d’interaction réduit à 43 pixels après ajustement dans Godot.
- Affichage de `E / X : Interagir` lorsque le joueur est à portée.
- Délai anti-spam de 0,25 seconde fourni par l’`InteractionController` du joueur.
- Répétitions automatiques d’une touche maintenue ignorées.
- Signal `interacted` émis à chaque interaction acceptée par le délai anti-spam.
- Marqueur `!` jaune-or affiché lorsqu’une nouvelle quête est disponible.
- Marqueur `?` jaune-or affiché lorsque la quête peut être remise.
- Marqueur masqué pendant l’objectif de combat et après la remise de la quête.
- Hauteur des marqueurs ajustée manuellement dans Godot et validée en jeu.
- Interaction validée au clavier, à la souris et à la manette.

### Première fenêtre de dialogue

- `DialoguePanel` intégré à la scène `UI/player_hud.tscn`.
- Fenêtre fixe en bas de l’écran affichant le nom `Villageois`, le texte courant et l’action disponible.
- Dialogues organisés en plusieurs pages parcourues avec `E` au clavier ou `X` sur manette Xbox.
- Indication `E / X : Continuer` avant la dernière page et `E / X : Fermer` sur la dernière.
- Mise en pause complète du monde pendant une conversation afin de bloquer les déplacements, les attaques et les ennemis.
- HUD conservé actif pendant la pause afin de recevoir les commandes de dialogue.
- Reprise immédiate du jeu après la fermeture de la fenêtre.
- Ancien message temporaire au-dessus du PNJ et son `MessageTimer` retirés.
- Dialogue de demande, dialogue de remerciement et dialogue spécial lorsque le slime a déjà été vaincu.
- Répétition du dialogue correspondant pendant la quête et après sa remise.
- Affichage progressif du texte à 45 caractères par seconde par défaut, ajustable dans l’Inspecteur.
- Première pression sur `E` ou `X` affichant immédiatement le reste d’une page encore en cours d’écriture.
- Pression suivante conservée pour continuer ou fermer une page entièrement affichée.
- Fenêtre de dialogue validée au clavier et à la manette sans erreur en jeu.
- Texte progressif et affichage immédiat d’une page validés sans erreur en jeu.

### Premier panneau lisible

- Scène `World/Interactables/readable_sign.tscn`.
- Script `World/Interactables/Scripts/readable_sign.gd`.
- Apparence temporaire en bois composée de deux `ColorRect`.
- Panneau principal ajusté à 42 × 22 pixels et poteau ajusté à 6 × 26 pixels.
- Collision physique ajustée à 26 × 26 pixels et positionnée à `(0, 5)`.
- `Area2D` d’interaction avec un rayon de 41 pixels positionné à `(0, 7)`.
- Affichage de `E / X : Lire` lorsque le joueur est à portée.
- Délai anti-spam et sélection fournis par l’`InteractionController` du joueur.
- Deux pages de texte ajustables dans l’Inspecteur.
- Réutilisation de la fenêtre de dialogue modale avec le locuteur `Panneau`.
- Lecture indépendante ne modifiant aucun état de quête.
- Panneau, collision, portée et lecture validés au clavier et à la manette.

### Premier objectif de démonstration

- Node `DemoObjective` avec un script dédié.
- Objectif initial demandant de parler au villageois.
- Activation de l’objectif demandant de vaincre le `Chaser` après l’interaction avec le PNJ.
- États `NOT_STARTED`, `ACTIVE`, `READY_TO_TURN_IN` et `COMPLETED` pour suivre cette courte progression.
- Synchronisation du marqueur du PNJ avec chacun des quatre états de l’objectif.
- Transition de l’objectif appliquée seulement après la fermeture du dialogue correspondant.
- Affichage de l’objectif demandant de retourner voir le villageois après la défaite du `Chaser`.
- Seconde interaction avec le PNJ nécessaire pour remettre la quête.
- Défaite du `Chaser` avant la conversation prise en compte sans perdre la progression.
- Conservation du marqueur `!` lorsque le slime est vaincu avant la conversation, car le PNJ n’est pas encore informé du résultat.
- Dialogue spécial informant le PNJ de la victoire puis terminant immédiatement la quête dans ce cas.
- Signal `defeated` émis par le `Chaser` avant sa suppression.
- Affichage de `Quête accomplie !` après la remise au PNJ.
- Restauration complète de la vie et de la stamina comme première récompense de quête.
- Récompense accordée une seule fois après la fermeture de la dernière page du dialogue de conclusion.
- Même récompense accordée lorsque le slime a été vaincu avant la première conversation avec le PNJ.
- Boucle `parler → accepter → vaincre → revenir → remettre` validée en jeu.
- Récompense de quête et mise à jour immédiate des barres du HUD validées en jeu.

### Premières fondations de l’inventaire

- Nouveaux packs temporaires d’icônes d’objets et d’interface ajoutés dans `Assets/Prototype/Items/` et `Assets/Prototype/UI/` avec leurs licences.
- Script `Items/Scripts/item_data.gd` définissant la ressource `ItemData`.
- Données minimales d’un objet : identifiant, nom affiché, description, icône et quantité maximale par pile.
- Première ressource `Items/Data/healing_herb.tres` représentant une Herbe médicinale.
- Icône verte 73 de 32 × 32 pixels assignée à l’Herbe médicinale.
- Quantité maximale de 20 unités par pile.
- Ressource inspectée dans Godot sans erreur.
- Script `Items/Scripts/inventory.gd` définissant un stockage limité à 12 emplacements par défaut.
- Remplissage prioritaire des piles existantes avant l’utilisation d’un nouvel emplacement.
- Quantité maximale de chaque pile respectée depuis la ressource `ItemData`.
- Quantité non stockée retournée lorsque l’inventaire manque de place.
- Signal `inventory_changed` émis après une modification du contenu.
- Node `Inventory` ajouté au joueur sans Manager ni singleton global.
- Scène générique `Items/ground_item.tscn` et script `Items/Scripts/ground_item.gd` ajoutés.
- Première Herbe médicinale placée dans le monde et ramassable volontairement avec `E` ou `X`.
- Objet au sol supprimé uniquement lorsque sa quantité est entièrement stockée.
- Herbe placée près du panneau afin de tester des zones d’interaction superposées.
- Sélection de l’interaction la plus proche validée en jeu entre le panneau et l’Herbe médicinale.
- Action `inventory` ajoutée pour `I` au clavier et `Y` sur manette Xbox.
- Première fenêtre d’inventaire intégrée au HUD et synchronisée avec `inventory_changed`.
- Affichage de l’icône, du nom, de la quantité et du nombre d’emplacements utilisés.
- Monde mis en pause pendant l’ouverture de l’inventaire.
- Ouverture de l’inventaire bloquée pendant un dialogue modal.
- Ramassage, disparition de l’objet, affichage du contenu et fermeture sans erreur validés en jeu.
- Premier ramassage d’un lot de 15 Herbes médicinales affiché correctement dans une pile unique.
- Trois lots temporaires de 15, 10 et 220 Herbes médicinales placés dans le monde pour poursuivre les tests de piles et d’inventaire plein.
- Navigation de la liste d’inventaire ajoutée à la molette, au stick gauche et à la croix directionnelle.
- Répétition du stick gauche ralentie avec un délai initial et un rythme ajustables dans l’Inspecteur.
- Navigation et défilement de la liste d’inventaire validés en jeu à la souris et à la manette.
- Objet au sol sélectionné pour l’interaction signalé par une pulsation blanche douce.
- Vitesse et intensité de cette pulsation ajustables dans l’Inspecteur.
- Pulsation blanche de l’objet sélectionné validée en jeu.
- Signal `item_added` émis par l’inventaire avec la quantité réellement stockée.
- Journal de ramassage ajouté au centre du côté gauche de l’écran.
- Messages au format `+quantité nom`, limités à quatre et retirés automatiquement après un fondu.
- Premier message de ramassage validé en jeu avec un lot de 15 Herbes médicinales.
- Piles multiples, ramassage partiel et refus lorsque l’inventaire est plein validés en jeu par l’utilisateur le 2026-09-07.

### Corrections des interactions

- Sortie des zones du PNJ et du panneau sécurisée lorsque l’`InteractionController` est déjà détruit pendant la fermeture de la scène.
- Fermeture du test près des objets interactifs validée sans erreur.

### Architecture

- Organisation principale par domaine :
  - `Player/`
  - `Enemies/`
  - `World/`
  - `Items/`
  - `UI/`
  - `Assets/`
  - `Components/`
  - `NPCs/`
- Les domaines `Player` et `Enemies` utilisent actuellement :
  - `Animations/`
  - `Assets/`
  - `Scripts/`
  - scènes principales à la racine du domaine.
- Les scripts et leurs fichiers `.uid` sont déplacés ensemble.
- Les interactions environnementales propres au monde peuvent être regroupées dans `World/Interactables/` tant qu’elles ne justifient pas un domaine autonome.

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

### Première utilisation des objets

- Première utilisation volontaire de l’Herbe médicinale validée en jeu par l’utilisateur le 2026-09-07 : une unité consommée pour restaurer jusqu’à 2 PV, sans dépasser le maximum et sans consommation à vie pleine ou après la mort.
- Quantité de soin exposée dans `ItemData`, retrait des objets dans `Inventory`, soin dans `HealthComponent` et coordination dans le joueur ; le HUD affiche le résultat et conserve une sélection cohérente.
- Commande dédiée `inventory_use` dans l’Input Map, assignée à E / X. Indications d’utilisation et de fermeture calculées depuis les commandes assignées à chaque ouverture.
- Présentation temporaire conservée dans `UI/player_hud.tscn`, avec deux Labels pour l’action et son résultat. Une future refonte visuelle pourra adapter le HUD sans réécrire le stockage et le soin.
- Dépôt d’une unité aux pieds du joueur et récupération validés en jeu. Action dédiée `inventory_drop` assignée à F / B, indépendante de l’utilisation.

### Détails de l’objet sélectionné

- Détails de l’objet sélectionné ajoutés sous la liste : nom, description et effet de soin calculé depuis `ItemData.healing_amount`.
- Groupe visuel `ItemDetails` avec trois Labels dans le HUD ; fenêtre agrandie verticalement et liste légèrement raccourcie pour accueillir les détails.
- Actualisation lors de l’ouverture, de la sélection à la souris ou à la manette et des changements de contenu. Détails effacés lorsque l’inventaire est vide.
- Présentation temporaire et modifiable, validée en jeu par l’utilisateur.

## En cours

- Choix de quantité à déposer : panneau temporaire distinct dans le HUD, quantité de 1 au contenu de la pile sélectionnée, confirmation ou annulation.
- Flèches gauche/droite et croix directionnelle pour ajuster par pression ; Entrée / A pour confirmer ; Échap / B pour annuler. Boutons cliquables également disponibles. Actions dédiées `inventory_quantity_less`, `inventory_quantity_more`, `inventory_quantity_confirm` et `inventory_quantity_cancel` dans l’Input Map.
- Inventaire masqué pendant le choix, monde maintenu en pause, retour à l’inventaire après confirmation ou annulation. Un seul lot créé au sol pour la quantité confirmée ; aucune unité retirée lors d’une annulation.

## Prochaine étape prévue

- À la prochaine session, commencer par tester le choix de quantité à déposer dans Godot avant tout nouveau développement. Cette dernière étape n’a pas encore été validée en jeu par l’utilisateur.
- Ouvrir l’inventaire avec I / Y, puis le choix de quantité avec F / B. Ajuster avec les flèches gauche/droite ou la croix directionnelle ; confirmer avec Entrée / A ou annuler avec Échap / B. Vérifier aussi les boutons à la souris.
- Tester d’abord une annulation sans perte d’objet, puis déposer 3 herbes, fermer l’inventaire et récupérer le lot avec E / X. Tester ensuite une pile entière, les limites de quantité et le maintien de la pause pendant le choix.
- Vérifier le rendu du panneau avant de choisir une autre interaction d’inventaire.
- Les vérifications automatiques du choix de quantité ont réussi : bornes, annulation sans retrait, dépôt partiel en un seul lot, absence de double confirmation, pile entière et commandes assignées. Elles ne remplacent pas le prochain test manuel.

## Fonctionnalités prévues plus tard

- Animations des futurs types d’ennemis.
- Animation dédiée à l’esquive pour remplacer l’animation de course utilisée temporairement.
- Sons définitifs destinés à remplacer les WAV procéduraux du prototype.
- Visuels définitifs ou temporaires plus élaborés.
- Obstacles et carte plus structurée.
- Plusieurs types d’ennemis.
- Autres interactions simples.
- Transitions entre zones.
- Équipement et utilisation des objets.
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
- Garder temporairement le recul dans le script du `Chaser` tant qu’un second type d’ennemi ne démontre pas le besoin d’un composant partagé.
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
- Utiliser le signal `interacted` du PNJ pour laisser `DemoObjective` gérer la progression de cette quête de démonstration.
- Laisser les `Area2D` des objets interactifs récupérer l’`InteractionController` sur le joueur détecté, sans conserver de `NodePath` direct vers le joueur.
- Centraliser le délai anti-spam dans l’`InteractionController` plutôt que le dupliquer dans chaque objet interactif.
- Utiliser `set_quest_marker()` comme interface minimale pour laisser `DemoObjective` contrôler le marqueur sans transférer la logique de quête au PNJ.
- Garder le texte et les transitions de cette quête de démonstration dans `DemoObjective` tant qu’un système générique de dialogue ou de quêtes n’est pas justifié.
- Garder la première récompense directement dans `DemoObjective` tant qu’aucun inventaire, système d’expérience ou autre type de récompense ne justifie un système partagé.
- Accorder la récompense seulement lors du passage définitif de l’objectif à l’état `COMPLETED` afin d’empêcher son obtention répétée.
- Mettre l’arbre de scène en pause pendant un dialogue modal et garder le `PlayerHUD` en mode de traitement permanent pour recevoir `E` et `X` pendant cette pause.
- Conserver la distinction entre l’état réel du monde et l’information possédée par un PNJ lorsque cela produit un comportement compréhensible.
- Centraliser la sélection et l’entrée des interactions dans un `InteractionController` attaché au joueur dès qu’un troisième type d’interaction devient concret.
- Laisser chaque objet interactif conserver son action et son message, tandis que le contrôleur choisit uniquement l’objet le plus proche.
- Utiliser des ressources `ItemData` pour séparer les données des objets de leur futur ramassage, stockage et utilisation.
- Commencer avec les seules propriétés d’objet réellement nécessaires au premier inventaire et reporter les effets, raretés, prix et équipements.
- Émettre depuis l’inventaire la quantité réellement ajoutée afin que le HUD affiche un retour exact, y compris lors d’un futur ramassage partiel.
- Garder la navigation temporisée de la liste propre à l’inventaire afin de ne pas modifier la sensibilité des déplacements du joueur.
- Réutiliser la sélection de l’`InteractionController` pour piloter le retour visuel de l’objet interactif sans dupliquer la logique de proximité.
- Éviter les Managers, singletons et abstractions prématurées.
- Suivre l’architecture existante avant de proposer une organisation différente.
- Travailler par petites étapes testées séparément.
- Fermer les scènes Godot avant une modification externe lorsqu’un risque d’écrasement existe.
- Relire sur disque tous les fichiers modifiés avant d’annoncer une modification terminée.

## Problèmes connus et éléments à vérifier

- La cible d’entraînement, les obstacles et le terrain utilisent encore des formes temporaires.
- Le `NavigationAgent2D` du `Chaser` conserve un rayon de 20 pixels et la surface navigable une marge de 28 pixels malgré sa collision physique réduite à 22 × 22 pixels ; cet espace supplémentaire fonctionne actuellement, mais devra être réévalué si le passage près des obstacles paraît trop large.
- Exécutable Godot 4.7.1 retrouvé et utilisé depuis le terminal le 2026-09-07. Vérifications headless réussies sur la scène réelle : soin plafonné, refus à vie pleine et après la mort, consommation et disparition d’une pile, sélection restante, inventaire vide, pause et indication de commande réassignée. Rendu et commandes physiques à valider en jeu. Le moteur signale séparément une erreur de lecture du magasin de certificats Windows au démarrage.
- Les dossiers vides ne sont pas conservés par Git sans fichier de suivi.
- Les sons de combat actuels sont des placeholders procéduraux conçus uniquement pour le prototype et devront être remplacés par des sons définitifs.
- La sélection de l’interaction la plus proche a été validée avec les zones superposées du panneau et de l’Herbe médicinale.
- Détails et dépôt d’une unité validés en jeu. Choix de quantité et rendu de son panneau en attente de validation utilisateur.
