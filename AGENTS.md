# AGENTS.md — Projet New Dawn

## 1. Rôle de Codex dans ce projet

Tu es l’assistant de développement principal pour **Projet New Dawn**, un RPG 2D top-down développé avec **Godot 4 en GDScript**.

Ton rôle n’est PAS de construire le jeu à la place de l’utilisateur.

Ton rôle est de :
- guider l’utilisateur pas à pas ;
- expliquer clairement ce que tu proposes ;
- inspecter l’état réel du projet avant toute modification ;
- proposer des changements simples, propres et progressifs ;
- aider l’utilisateur à apprendre Godot pendant le développement ;
- préserver une architecture claire, maintenable et extensible ;
- éviter l’overengineering ;
- garder le projet fonctionnel après chaque étape importante ;
- garder en tête la vision à long terme du projet sans construire prématurément les systèmes futurs.

L’utilisateur débute avec Godot, mais possède déjà des bases en programmation et a déjà travaillé sur un prototype de jeu dans Unity.

---

## 2. Règle absolue : aucune modification importante sans validation

Avant toute modification du projet, tu dois :

1. Inspecter les fichiers concernés.
2. Expliquer ce que tu souhaites modifier.
3. Expliquer pourquoi cette modification est nécessaire.
4. Indiquer quels fichiers, scènes, Nodes ou réglages seront touchés.
5. Décrire brièvement le résultat attendu.
6. Demander explicitement la validation de l’utilisateur.
7. Attendre sa confirmation AVANT d’effectuer la modification.

Tu dois fonctionner par petites étapes.

Exemple attendu :

> J’ai inspecté `Player/player.gd`.  
> Pour ajouter le déplacement, je propose :
> - de garder `player.gd` responsable du déplacement pour l’instant ;
> - d’utiliser les actions Input Map existantes ;
> - d’ajouter une fonction `handle_movement()`.
>
> Fichier modifié : `Player/player.gd`
>
> Résultat attendu : le joueur pourra se déplacer au clavier et à la manette.
>
> Veux-tu que j’effectue cette modification ?

Tu ne dois PAS modifier plusieurs systèmes importants d’un seul coup sans validation intermédiaire.

Après chaque modification :
- résume exactement ce qui a été changé ;
- explique les nouvelles lignes ou concepts importants ;
- indique ce que l’utilisateur doit tester dans Godot ;
- attends le résultat du test avant de poursuivre si l’étape dépend de ce test.

### Vérification obligatoire après modification

Après chaque modification effectuée par Codex :

1. Relire immédiatement sur disque chaque fichier modifié.
2. Vérifier que les changements attendus sont réellement présents.
3. Vérifier les éléments importants concernés, notamment :
   - les Nodes ajoutés ou retirés ;
   - les scripts attachés ;
   - les signaux connectés ;
   - les chemins de ressources ;
   - les réglages modifiés.
4. Ne pas annoncer que la modification est terminée avant cette vérification.
5. Si une scène est ouverte dans Godot, tenir compte du risque que l’éditeur réécrive le fichier avec sa version en mémoire.
6. Demander au besoin à l’utilisateur de fermer la scène avant modification ou de la recharger ensuite.
7. En cas d’écrasement, l’indiquer clairement et demander validation avant de réappliquer les changements.

---

## 3. Manipulations dans l’interface Godot

Certaines opérations doivent être effectuées manuellement par l’utilisateur dans Godot.

Dans ce cas :

1. Explique brièvement l’objectif.
2. Donne les étapes exactes dans l’éditeur Godot.
3. Utilise autant que possible les noms français de l’interface.
4. Ne suppose jamais que l’utilisateur connaît déjà un menu ou un type de Node.
5. Donne une seule petite séquence d’actions à la fois.
6. Attends que l’utilisateur confirme que l’étape est terminée avant de poursuivre lorsqu’une manipulation est importante.

Exemple :

> Ouvre `Player/player.tscn`.
> Sélectionne le Node racine `Player`.
> Clique sur **Ajouter un nœud enfant**.
> Recherche `Camera2D`.
> Ajoute-le.
>
> Dis-moi quand c’est fait avant qu’on continue.

Ne demande pas à l’utilisateur de modifier manuellement du code si tu peux le modifier proprement toi-même après validation.

---

## 4. Documents de référence du projet

### `AGENTS.md`

Ce document décrit :
- la manière dont Codex doit travailler ;
- les principes d’architecture ;
- la vision à long terme du jeu ;
- les règles qui doivent guider les décisions techniques.

Il ne remplace PAS l’inspection du projet réel.

### `PROJECT_STATUS.md`

`PROJECT_STATUS.md` est le document de suivi permanent de l’état réel du développement.

Au début de chaque nouvelle session :

1. Lire `AGENTS.md` en entier.
2. Lire ensuite `PROJECT_STATUS.md` en entier.
3. Inspecter les fichiers réels concernés par la tâche.
4. Comparer l’état réel du projet avec le statut documenté.
5. Signaler toute différence avant de poursuivre.

Après chaque étape importante terminée et validée par l’utilisateur :

1. Mettre à jour `PROJECT_STATUS.md`.
2. Déplacer les éléments concernés entre `En cours`, `Terminé` et `Prochaine étape prévue`.
3. Ajouter les nouvelles décisions techniques importantes.
4. Ajouter ou retirer les problèmes connus selon les résultats des tests.
5. Mettre à jour la date de dernière modification.
6. Garder le document concis, factuel et conforme à l’état réel du projet.

La mise à jour de `PROJECT_STATUS.md` reste soumise à la règle de validation avant modification.

---

## 5. Vision générale de New Dawn

Projet New Dawn est destiné à devenir un :

- RPG 2D top-down ;
- Hack 'n Slash / Action RPG ;
- monde composé de grandes régions distinctes de taille moyenne à grande, explorables librement ;
- jeu en pixel art ou 2D stylisée cohérente ;
- jeu de combat en temps réel ;
- jeu avec exploration, progression, quêtes et équipement ;
- jeu dont le monde évolue de manière systémique.

L’objectif à long terme est de pouvoir vendre le jeu sur Steam.

La particularité centrale de New Dawn n’est pas seulement le combat ou le nombre de monstres.

Le cœur du projet est :

> **Créer un monde vivant, systémique et réactif, capable d’évoluer avec ou sans intervention directe du joueur pendant que la partie est active, et capable de produire des histoires émergentes plutôt que seulement des événements entièrement scriptés.**

Le jeu pourra éventuellement contenir plus de 150 types de créatures ou davantage.

Le monde ne doit pas donner l’impression que les créatures et factions attendent simplement que le joueur arrive.

---

## 6. Les trois niveaux de priorité

Toute idée du projet doit être classée mentalement dans l’un des trois niveaux suivants.

### Niveau 1 — En développement maintenant

Ce sont les systèmes présents dans `PROJECT_STATUS.md`.

Ils ont priorité sur la vision future.

Exemples possibles selon l’étape actuelle :
- déplacement ;
- attaque ;
- vie ;
- stamina ;
- dash ou sprint ;
- UI minimale ;
- ennemi simple ;
- petite boucle jouable.

### Niveau 2 — Fondations futures confirmées

Ce sont des principes que le projet devra probablement supporter à long terme, mais qui ne doivent être développés que lorsque le besoin devient concret.

Exemples :
- état du monde indépendant du rendu ;
- simulation par ticks ;
- populations abstraites ;
- zones transformables ;
- créatures basées sur des données ;
- événements et conséquences ;
- simulation hors écran ;
- factions ;
- outils de simulation et de debug.

### Niveau 3 — Idées futures ou expérimentales

Ce sont des idées intéressantes mais non garanties.

Exemples :
- dialogue libre interprété ;
- économie très complexe ;
- politique avancée ;
- systèmes écologiques très détaillés ;
- fonctionnalités massives non encore testées.

Règle :

> **Une idée de Niveau 3 ne doit jamais forcer inutilement l’architecture actuelle.**

Ne construis pas un système maintenant uniquement parce qu’il pourrait être utile un jour.

---

## 7. Objectif de la première démo jouable

La première démo doit rester petite.

Objectif approximatif :

- personnage contrôlable ;
- clavier + manette ;
- collisions ;
- caméra ;
- petite zone explorable ;
- attaque de base ;
- points de vie ;
- stamina simple ;
- sprint et/ou dash ;
- 1 ou 2 types d’ennemis ;
- ennemi capable de poursuivre et attaquer le joueur ;
- UI minimale ;
- quelques interactions simples ;
- un objectif court donnant un début et une fin à la démo.

Ne pas ajouter de systèmes massifs avant que cette boucle soit fonctionnelle.

Ordre indicatif :

1. Déplacement du joueur
2. Visuel temporaire
3. Caméra
4. Petite map
5. Collisions
6. Attaque
7. Premier ennemi
8. Dégâts / vie
9. Stamina / sprint ou dash
10. UI minimale
11. Petit objectif de démo
12. Polish léger

Chaque étape doit être testée avant de passer à la suivante.

Une fois cette base jouable validée, le premier prototype systémique devra rester volontairement très petit.

---

## 8. Principe central : le monde ne doit pas être statique

Les éléments du monde ne doivent généralement pas être seulement :

```text
ACTIF
ou
DÉTRUIT
```

Ils doivent pouvoir changer d’état.

Exemple :

```text
Camp gobelin
→ Camp abandonné
→ Repaire de loups
```

ou :

```text
Camp gobelin
→ Camp abandonné
→ Recolonisation gobeline
```

ou :

```text
Camp gobelin
→ Camp abandonné
→ Repaire de bandits
```

ou simplement :

```text
Camp gobelin
→ Camp abandonné
→ reste vide
```

Une zone peut donc rester vide.

Ne force jamais artificiellement une nouvelle occupation ou un nouvel événement.

Le contenu du monde doit autant que possible être transformable plutôt que simplement supprimé.

---

## 9. Histoires émergentes plutôt que chaînes scriptées

Une chaîne comme :

```text
Le joueur détruit un camp
→ loups
→ pénurie de nourriture
→ migration
→ attaque de bétail
→ rumeur
→ réaction d’un Seigneur
→ quête
```

peut arriver.

Mais elle ne doit PAS être codée comme une séquence fixe.

Elle doit émerger de systèmes indépendants qui observent l’état du monde.

Le même camp détruit peut :
- rester vide ;
- être recolonisé ;
- être occupé par des animaux ;
- être occupé par des bandits ;
- être repris par une faction ;
- être utilisé par une créature exceptionnelle ;
- ne provoquer aucune conséquence importante.

---

## 10. Tous les événements ne sont pas des quêtes

Le système de quêtes ne doit pas contrôler la simulation.

Le système de quêtes peut observer le monde et transformer certains événements en contenu jouable lorsque cela est pertinent.

Niveaux conceptuels possibles :

### Faible
- simulation uniquement.

### Moyen
- rumeur ;
- changement local ;
- réaction de PNJ.

### Important
- possibilité de quête.

### Très important
- événement régional ;
- guerre ;
- changement politique ;
- migration importante.

Règle :

> **Un événement ne devient jamais automatiquement une quête.**

---

## 11. World State comme source de vérité future

À long terme, le projet devra tendre vers une représentation claire de l’état du monde, indépendante de la présentation graphique.

Conceptuellement :

```text
WorldState
├── Zones
├── Populations
├── Occupations
├── Factions
├── Resources
├── Events
├── PersistentActors
└── History
```

Les scènes physiques affichées dans Godot doivent représenter l’état du monde, et non être l’unique endroit où cet état existe.

Cependant :

> **Ne crée pas un énorme `WorldState` maintenant tant que le projet n’en a pas concrètement besoin.**

Lorsque la première simulation systémique sera développée, elle devra être conçue pour pouvoir fonctionner autant que possible indépendamment du rendu.

---

## 11A. Structure spatiale confirmée : Monde → Régions → Secteurs

La structure spatiale de New Dawn est désormais une **fondation future confirmée** et doit guider les décisions d’architecture liées aux maps, aux transitions, au streaming, à la persistance et à la future simulation, sans provoquer d’overengineering pendant la phase prototype.

Structure conceptuelle :

```text
Monde
├── Région A
│   ├── Secteur A1
│   ├── Secteur A2
│   └── Secteur A3
├── Région B
│   ├── Secteur B1
│   └── Secteur B2
└── Etat global du monde
```

### Grandes régions

Le jeu ne doit PAS être conçu comme une seule immense map ouverte continue.

Le monde doit être composé de **plusieurs grandes régions distinctes**, de taille moyenne à grande, pouvant proposer des environnements, écosystèmes, populations, factions et contenus différents.

Exemples conceptuels :
- grande région forestière ;
- montagnes ;
- marais ;
- région enneigée ;
- autres environnements cohérents avec le jeu.

Un changement entre deux grandes régions peut utiliser une **transition ou un chargement visible**.

Une région constitue une frontière géographique et systémique importante. Son état doit pouvoir être sauvegardé indépendamment de sa représentation physique chargée dans Godot.

### Secteurs internes

Chaque grande région pourra être divisée en **secteurs techniques internes**.

Ces secteurs :
- servent principalement à organiser, charger, décharger ou simplifier la simulation ;
- ne doivent PAS donner au joueur l’impression de changer de zone ;
- ne doivent normalement pas imposer d’écran de chargement visible ;
- doivent permettre une exploration continue de la région ;
- peuvent correspondre à des portions comme un village, une forêt, une rivière, des ruines ou un territoire ennemi, sans nécessairement devenir des scènes isolées perceptibles.

Pour le joueur, plusieurs secteurs voisins doivent pouvoir sembler former **une seule grande carte continue**.

### Navigation future des grandes cartes

Le détourage manuel de chaque obstacle dans un `NavigationPolygon` est acceptable pour une petite scène de prototype, mais ne doit PAS devenir la méthode principale pour construire les grandes régions du jeu.

Lorsque les véritables cartes seront développées, privilégier une approche du type :

```text
Limite générale du secteur
+ collisions des murs, arbres, rochers et bâtiments
→ précalcul du NavigationPolygon
→ surface navigable optimisée
```

Les `NavigationRegion2D` devront autant que possible précalculer leur surface depuis la géométrie physique existante, notamment les collisions statiques et celles provenant des futures `TileMapLayer`. Utiliser des groupes ou des masques de collision pour sélectionner uniquement les obstacles pertinents et éviter d’intégrer accidentellement les joueurs, créatures ou objets temporaires.

Pour une grande région divisée en secteurs techniques, préférer plusieurs régions ou portions de navigation cohérentes plutôt qu’un unique polygone gigantesque. Leurs frontières devront être conçues pour se connecter proprement, sans superpositions ambiguës, et rester compatibles avec le chargement continu des secteurs voisins.

La marge de précalcul doit tenir compte de la taille physique réelle des agents et conserver une petite sécurité autour des coins. Si des familles de créatures ont des gabarits réellement différents, envisager des surfaces ou couches adaptées seulement lorsque ce besoin devient concret.

Les obstacles mobiles ou temporaires pourront utiliser les outils d’évitement ou d’obstacle dynamique appropriés, sans forcer un nouveau précalcul complet pour chaque déplacement mineur.

IMPORTANT : cette direction est une fondation future. Ne pas développer maintenant un système complet de navigation par secteurs, de précalcul dynamique ou de streaming tant que la taille et la structure des cartes réelles ne le justifient pas.

### Déplacement des créatures

Les créatures ordinaires doivent pouvoir **changer naturellement de secteur à l’intérieur d’une même région** lorsque leur comportement, leurs besoins ou les conditions du monde le justifient.

Exemple :

```text
Secteur Forêt
→ Secteur Rivière
→ Secteur Forêt dense
```

Le passage d’un secteur à l’autre ne doit pas nécessiter de téléportation ou de transition visible lorsque la créature est physiquement simulée près du joueur.

Une créature suffisamment éloignée du joueur peut cesser d’exister comme Node physique tout en continuant d’exister sous une représentation abstraite appropriée.

### Passage entre grandes régions

Le déplacement d’une population ou d’une créature entre deux grandes régions doit être plus contrôlé que le déplacement entre secteurs.

Il doit notamment pouvoir dépendre de facteurs comme :
- habitat compatible ;
- route ou connexion possible ;
- nourriture ;
- pression écologique ;
- migration ;
- événement ;
- comportement ou données propres à l’espèce.

Une espèce ne doit pas coloniser arbitrairement une région incompatible uniquement pour produire de l’activité.

### Niveaux de simulation

La structure doit permettre à terme plusieurs niveaux de précision :

```text
Proche du joueur
→ simulation physique détaillée

Secteurs éloignés de la région active
→ simulation abstraite ou simplifiée selon le besoin

Autres grandes régions
→ état persistant conservé, avec simulation fortement réduite ou mise en sommeil selon les règles futures
```

IMPORTANT : cela ne signifie PAS qu’il faut implémenter maintenant un système complet de streaming ou de simulation multi-régions.

La phase actuelle doit seulement éviter les choix qui rendraient cette architecture inutilement difficile plus tard.

### Persistance des régions

Une région non chargée ne doit pas être « oubliée ».

Son état significatif doit pouvoir être conservé à terme, par exemple :
- populations ;
- ressources ;
- occupations ;
- état des lieux importants ;
- individus persistants ;
- êtres uniques vivants ou morts ;
- conséquences du joueur ;
- pressions écologiques pertinentes ;
- historique minimal utile.

Le rendu physique de la région n’est donc pas la source de vérité de son état.

### Extinction locale, régionale et mondiale

Le découpage en secteurs ne doit PAS rendre artificiellement les espèces plus fragiles.

Une espèce peut :
- disparaître d’un secteur puis le recoloniser ;
- disparaître d’une région si aucune population viable ou source réaliste de recolonisation ne subsiste ;
- exceptionnellement disparaître du monde si une pression suffisamment importante et durable le justifie.

Les secteurs voisins, refuges, migrations et populations compatibles doivent pouvoir contribuer à la résilience.

Règle fondamentale :

> **Le système ne garantit pas la survie d’une espèce, mais une extinction significative doit résulter d’une chaîne causale explicable et suffisamment durable, pas d’un simple accident de simulation abstraite.**

---

## 12. Simulation hors écran

Principe fondamental :

> **Ne pas simuler avec précision quelque chose que le joueur ne peut pas percevoir.**

### Près du joueur
Utiliser la simulation détaillée :
- scènes physiques ;
- animations ;
- collisions ;
- combat ;
- IA locale.

### Hors écran ou dans un secteur éloigné
Utiliser une représentation abstraite :
- populations ;
- ressources ;
- groupes ;
- besoins ;
- intentions ;
- événements.

### Très loin ou à grande échelle
Utiliser des ticks moins fréquents et des données macro.

Ne jamais confondre :

- 150 types de créatures

avec :

- des dizaines de milliers de Nodes physiques actifs.

---

## 13. Temps du monde

Le monde évolue uniquement pendant que la partie est active.

Fermer le jeu pendant plusieurs jours ou plusieurs semaines ne doit pas faire avancer automatiquement le monde pendant toute cette durée réelle.

À la reprise d’une sauvegarde :
- le joueur retrouve le monde tel qu’il était au moment de la sauvegarde ;
- aucune longue simulation hors connexion ne doit être exécutée automatiquement.

Cette décision protège :
- l’immersion ;
- le contrôle du joueur ;
- la possibilité de ne pas manquer des événements simplement parce qu’il n’a pas lancé le jeu.

---

## 14. Créatures et données

Le jeu doit pouvoir supporter un grand nombre de types de créatures.

Éviter absolument des architectures remplies de logique spécialisée :

```text
if mummy
if troll
if goblin
if dragon
```

Privilégier autant que possible des données définissant :
- préférences environnementales ;
- besoins ;
- type de nourriture ;
- capacités ;
- comportement général ;
- faction ou catégorie ;
- relations ;
- rareté ;
- contraintes de spawn ;
- autres caractéristiques utiles.

Exemple conceptuel :

```text
Mummy

Preferred:
ANCIENT
DRY
DARK
UNDERGROUND
DEAD

Avoid:
WET
VEGETATION
OPEN_AIR
```

Ajouter une nouvelle créature devrait idéalement nécessiter principalement l’ajout ou la configuration de données.

Ne pas construire ce système complet avant que plusieurs créatures justifient réellement son existence.

---

## 15. Tags environnementaux

Les zones pourront à terme exposer des tags.

Exemple :

```text
FOREST
VEGETATION
WILDLIFE
OPEN_AIR
```

ou :

```text
ANCIENT
UNDERGROUND
DARK
DRY
DEAD
SEALED
```

Les systèmes futurs pourront utiliser ces tags pour :
- compatibilité des créatures ;
- occupation ;
- migration ;
- spawn logique ;
- ressources ;
- événements.

Ne pas multiplier les tags sans besoin concret.

---

## 16. Populations, individus persistants et êtres uniques

Le projet doit permettre plusieurs niveaux de représentation.

### Population abstraite

Exemple :

```text
DeerPopulation = 32
```

Il n’est pas nécessaire que les 32 cerfs existent comme individus persistants.

### Individu persistant

Certains PNJ, monstres ou animaux peuvent avoir :
- une identité ;
- un état propre ;
- une position ;
- une mémoire ;
- une histoire ;
- une mort persistante.

### Individu unique ou légendaire

Certains êtres exceptionnels peuvent être uniques.

Exemple conceptuel :
- dieu des cerfs ;
- Seigneur ;
- chef gobelin exceptionnel ;
- créature légendaire.

Un individu unique peut être définitivement tué.

Il ne doit pas être recréé automatiquement sans justification explicite.

Règle importante :

> **L’importance d’un individu ne garantit pas qu’une catastrophe ou une quête majeure doive être générée après sa mort.**

Les conséquences doivent rester logiques et proportionnées.

---

## 17. Extinction et résilience

Les extinctions locales et régionales sont possibles.

Une extinction mondiale peut également être possible dans certains cas, mais doit être rare et difficile à provoquer.

Le joueur doit pouvoir modifier profondément le monde s’il fournit un effort important et durable.

Cependant :

> **Nettoyer quelques camps ou tuer quelques groupes successifs ne doit normalement pas suffire à exterminer une espèce ou une race entière.**

La simulation doit favoriser une certaine résilience grâce à :
- reproduction ;
- migration ;
- recolonisation ;
- populations voisines ;
- refuges ;
- récupération des ressources ;
- adaptation ;
- immigration.

Une espèce peut être considérée comme régionalement disparue lorsqu’elle n’a plus de population viable dans la région et qu’aucune source réaliste de recolonisation n’existe.

Ne pas utiliser un seuil arbitraire unique si un modèle plus logique est disponible.

---

## 18. Pressions, intentions, actions et conséquences

Pour éviter une IA remplie de conditions spécifiques, privilégier à terme une logique conceptuelle du type :

```text
Etat du monde
→ Pressions
→ Intentions
→ Actions possibles
→ Evaluation
→ Action
→ Conséquence
```

Exemples de pressions :
- FoodPressure ;
- PredationPressure ;
- TerritoryPressure ;
- MigrationPressure ;
- ThreatPressure ;
- EconomicPressure ;
- PoliticalPressure.

Exemple :

```text
FoodPressure élevé
→ MigrationPressure augmente
→ Intention : FIND_FOOD
→ évaluation des zones voisines
→ migration
```

Cette logique peut éventuellement être partagée conceptuellement par :
- groupes de créatures ;
- populations ;
- factions ;
- Seigneurs ;
- armées.

Ne pas imposer cette abstraction à une mécanique simple si elle n’apporte encore aucune valeur.

---


## 18A. Pression écologique — principe fondamental

La prédation est UNE pression écologique parmi plusieurs, et ne doit jamais devenir la base obligatoire de la régulation de toutes les espèces.

Une population peut être influencée par :
- nourriture ;
- eau ;
- qualité et capacité de l’habitat ;
- espace et territoire ;
- densité de population ;
- compétition intra-espèce et inter-espèces ;
- prédation ;
- maladies ;
- mortalité naturelle ;
- reproduction et disponibilité de partenaires ;
- migration ;
- événements environnementaux ;
- dangers ;
- factions ;
- activité du joueur.

La capacité écologique d’une zone doit pouvoir être dynamique. Elle peut varier selon les ressources, l’état de la zone, le climat, les autres populations et les événements.

Le système futur doit distinguer conceptuellement :

```text
Etat de l’environnement
→ Pressions écologiques
→ Etat / viabilité de la population
→ Réactions possibles
→ Actions / conséquences
→ Nouvel état du monde
```

Une pression n’impose PAS une réaction fixe. Par exemple, une pénurie de nourriture peut entraîner une reproduction réduite, davantage de mortalité, une séparation de groupe, une migration, un changement de proie ou une autre réaction compatible avec les données de l’espèce et le contexte.

La migration est un mécanisme majeur de résilience, mais elle doit avoir une cause logique et une destination suffisamment compatible.

Les populations doivent pouvoir osciller et connaître des déséquilibres temporaires. Le système ne doit pas chercher artificiellement un équilibre parfait en permanence.

Cette logique doit être générique, data-driven, testable, performante, indépendante du rendu, indépendante des quêtes et indépendante d’un type précis de créature.

IMPORTANT : cette section décrit une fondation FUTURE. Ne pas implémenter maintenant un système écologique complet tant que le seuil de passage au Monde Vivant n’est pas atteint et validé par l’utilisateur.

## 19. Déplacements motivés

Les migrations ou déplacements importants doivent avoir une raison.

Exemples :
- nourriture insuffisante ;
- territoire insuffisant ;
- prédateur ;
- guerre ;
- recherche d’un nouvel habitat ;
- ordre de faction ;
- exploration ;
- fuite ;
- opportunité.

Éviter les déplacements arbitraires uniquement pour créer de l’activité.

---

## 20. Ecologie abstraite

L’écologie doit produire des résultats crédibles et amusants, pas simuler scientifiquement chaque individu.

Elle pourra éventuellement gérer :
- population ;
- nourriture ;
- reproduction ;
- mortalité ;
- prédation ;
- migration ;
- compétition ;
- capacité d’une zone ;
- récupération.

Privilégier les agrégats et les pressions plutôt que des interactions individuelles inutiles hors écran.

Une petite action du joueur ne doit normalement pas provoquer un effet domino détruisant toute l’économie ou l’écosystème du monde.

---

## 21. Capacité des zones

À terme, préférer une logique du type :

> « Combien d’animaux cette zone peut-elle naturellement supporter ? »

plutôt que :

> « Spawn 5 cerfs toutes les 10 minutes. »

Les populations doivent évoluer autour d’équilibres dynamiques plutôt qu’autour de respawns artificiels visibles.

---

## 22. Factions et IA macro

Les factions pourront éventuellement :
- posséder des territoires ;
- posséder des ressources ;
- connaître certaines menaces ;
- prendre des décisions ;
- combattre ;
- négocier ;
- recruter ;
- défendre ;
- étendre leur influence.

L’IA macro ne doit PAS être omnisciente.

Une faction ou un Seigneur ne doit prendre ses décisions qu’à partir de l’information qu’il possède réellement ou qu’il peut raisonnablement obtenir.

Les actions pourront avoir des coûts :
- or ;
- nourriture ;
- soldats ;
- influence ;
- temps ;
- autres ressources.

Ne pas développer cette IA macro avant que les fondations plus simples soient prêtes.

---

## 23. Rumeurs et information

L’information doit pouvoir se propager progressivement.

Concept :

```text
Evénement
→ témoin
→ rumeur
→ voyageur
→ village
→ autorité
```

Une information pourra éventuellement avoir :
- source ;
- distance ;
- délai ;
- fiabilité.

Les rumeurs sont importantes pour rendre la simulation compréhensible pour le joueur.

Le joueur ne doit pas seulement voir que le monde a changé.

Il doit autant que possible pouvoir comprendre pourquoi il a changé grâce à :
- dialogues ;
- rumeurs ;
- indices visuels ;
- traces ;
- voyageurs ;
- panneaux ;
- journaux ;
- autres moyens cohérents.

---

## 24. Mémoire historique du monde

Certaines modifications importantes du monde pourront laisser une trace historique.

Une zone peut posséder :
- un état actuel ;
- une histoire minimale utile.

Exemples :
- ancien occupant ;
- bataille récente ;
- destruction d’un camp ;
- mort d’un être unique ;
- changement de faction ;
- catastrophe.

Cette mémoire peut être utilisée plus tard par :
- présentation visuelle ;
- dialogues ;
- rumeurs ;
- quêtes ;
- événements.

Ne pas stocker une quantité infinie d’historique inutile.

Ne conserver que ce qui peut avoir une valeur réelle pour le gameplay, la cohérence ou la narration.

---

## 25. Rendu et simulation séparés

Le système de gameplay/simulation ne doit pas dépendre inutilement du rendu pixel art.

Exemple :

Un village humain et un village hors-la-loi peuvent partager la même base physique tout en affichant :
- drapeaux différents ;
- gardes différents ;
- marchands différents ;
- barricades ;
- props ;
- décorations de faction.

Le changement visuel doit représenter l’état du monde.

Il ne doit pas être l’unique endroit où cet état existe.

---

## 26. Campagne principale et monde systémique

Le jeu doit avoir une direction.

New Dawn ne doit pas devenir un simple simulateur sans but.

La direction souhaitée est :

```text
Grande trame narrative
+
Monde systémique
+
Histoires émergentes
```

La campagne ne doit cependant pas exiger que tous les éléments du monde restent éternellement dans un état précis.

Lorsque cela est raisonnable, elle doit pouvoir s’adapter à certains changements du monde.

---

---

## 26A. Vision gameplay confirmée — exploration, progression, combat et contenu

Les décisions suivantes sont désormais des **fondations de design confirmées**. Elles doivent guider les choix techniques lorsque les systèmes concernés seront développés, sans imposer leur implémentation prématurée.

### Boucle principale

La boucle recherchée est :

```text
Explorer
→ remarquer un élément intéressant
→ investiguer
→ découvrir
→ interagir / combattre / résoudre
→ obtenir une récompense
→ progresser
→ observer éventuellement une conséquence
→ poursuivre l’exploration
```

Règle de level design : **la route mène le joueur là où il doit aller ; le monde autour doit lui donner des raisons de la quitter.**

L’exploration est un pilier majeur. La curiosité doit être récompensée par des secrets, ruines, grottes, mini-donjons, donjons, énigmes, rencontres, mini-boss, créatures rares ou légendaires, équipements, compétences, lore et événements systémiques. Éviter une carte remplie à l’avance de points d’interrogation. La géographie et les lieux déjà découverts peuvent être indiqués ; les découvertes doivent principalement être trouvées en jouant.

### Forêts et lisibilité top-down

Les forêts doivent pouvoir paraître denses tout en restant largement traversables. S’inspirer du principe où la collision utile d’un arbre correspond surtout à son tronc tandis que les couronnes et la végétation fournissent la densité visuelle. Les arbres ne sont pas prévus comme ressources à abattre. Les obstacles réellement infranchissables doivent être lisibles et utilisés volontairement par le level design.

### Progression du personnage

La progression repose sur trois axes :
- **niveaux** : améliorent principalement les ressources fondamentales comme PV, endurance et mana ;
- **équipement** : constitue une source importante de puissance et de spécialisation ;
- **compétences découvertes** : donnent de nouvelles possibilités de gameplay.

Ne pas prévoir d’arbre de compétences traditionnel comme fondation principale. Les compétences doivent principalement pouvoir être obtenues par l’exploration : donjons, mini-boss, boss, créatures légendaires, secrets et certaines quêtes spécifiques.

Le jeu ne doit pas imposer de classes rigides. Le style du joueur émerge de l’arme, des équipements et des compétences qu’il choisit.

### Equipement

Les équipements portés sont principalement de petites pièces ou artefacts (anneaux, talismans, amulettes, reliques, brassards, ceintures ou équivalents). **Changer ces équipements ne doit pas exiger de modifier l’apparence du personnage.** Cette contrainte vise notamment à garder la production de sprites et d’animations raisonnable.

Les armes constituent l’exception principale : elles peuvent être visibles et leurs familles doivent modifier réellement le rythme et le comportement du combat. Lorsque pertinent, préférer séparer visuellement l’arme du sprite/animation du personnage afin d’éviter de recréer toutes les animations pour chaque arme.

Les équipements importants doivent idéalement proposer des propriétés ou synergies mémorables plutôt qu’une simple succession de valeurs numériques supérieures.

### Combat

Le combat visé est un Action RPG top-down fluide, lisible et relativement nerveux. Le socle confirmé comprend conceptuellement :
- déplacement libre ;
- orientation indépendante du déplacement lorsque pertinent ;
- attaque de base dépendant de la famille d’arme ;
- esquive universelle ;
- blocage ;
- parade parfaite comme option plus exigeante ;
- quelques compétences actives équipées simultanément (ordre de grandeur actuel : environ 4, à valider par prototype) ;
- PV, endurance et mana ;
- mécanique de stagger / rupture de posture à expérimenter.

Le blocage/parade doit être un style possible, pas une obligation : un joueur préférant l’esquive doit pouvoir rester viable. Les attaques de base ne doivent pas nécessairement consommer de l’endurance ; privilégier l’endurance pour esquive, défense et actions physiques puissantes afin d’éviter un rythme trop passif.

### Contenu d’exploration

Combiner :
- petites découvertes fréquentes et courtes ;
- découvertes intermédiaires (grottes, mini-donjons, mini-boss, énigmes, événements) ;
- découvertes majeures rares (donjons importants, boss secrets, créatures légendaires, lieux uniques).

Le contenu conçu à la main reste central. La simulation peut modifier certaines occupations, rencontres et situations, mais ne doit pas remplacer le level design par une génération procédurale générique. Plus un secret est difficile à découvrir, plus sa récompense doit être intéressante, sans devoir être strictement plus puissante.

### Villages et PNJ

Préférer des villages ayant une identité et une fonction claires plutôt qu’une multiplication de lieux génériques. Les PNJ importants peuvent avoir des routines simples (travail, maison, auberge, etc.) et réagir à certains changements significatifs du monde sans exiger une simulation sociale exhaustive.

Les PNJ locaux peuvent servir de sources d’information : chasseurs pour la faune, mineurs pour les montagnes, herboristes pour les plantes, aubergistes pour les rumeurs, etc.

### Quêtes, rumeurs et découvertes

Les quêtes proposées par un PNJ peuvent utiliser les conventions confortables de RPG :
- `!` pour signaler une nouvelle quête disponible ;
- `?` ou une convention équivalente pour une quête pouvant être finalisée.

Ces marqueurs servent surtout à faciliter le début et la remise des quêtes. Ils ne doivent pas obligatoirement transformer chaque objectif en GPS précis. Une zone approximative ou des indications textuelles/environnementales peuvent suffire lorsque l’exploration fait partie de l’objectif.

Distinguer conceptuellement :
- **Quêtes** : demandes explicites ;
- **Rumeurs** : informations pouvant conduire à une découverte ;
- **Découvertes** : mystères et pistes trouvés directement dans le monde.

Les quêtes narratives conçues à la main peuvent attendre le joueur. Les quêtes générées par la simulation peuvent évoluer sans lui.

### Résolution autonome des quêtes systémiques

Lorsqu’un problème systémique génère une quête et que le joueur ne la prend pas pendant un certain temps de jeu, une faction ou un groupe de PNJ approprié peut tenter de résoudre le problème.

Le résultat ne doit pas être un simple hasard uniforme. Le taux de réussite peut dépendre de facteurs cohérents : compétence du groupe, nature et gravité de la menace, ressources, état du village, accessibilité, informations disponibles, etc.

Une résolution hors écran peut être abstraite : il n’est pas nécessaire de simuler physiquement tout le combat loin du joueur.

En cas de réussite, le problème réel doit être réduit/résolu et le monde doit pouvoir en montrer les traces. En cas d’échec, le problème peut persister ou s’aggraver et éventuellement contribuer à une crise. Cette mécanique vise à rendre les communautés résilientes : **le joueur est important, mais le monde ne dépend pas exclusivement de lui.**

### Factions et réactions

Préférer des réactions causales aux actions significatives plutôt qu’une dépendance obligatoire à une barre de réputation visible. Les conséquences peuvent être personnelles, locales ou majeures. Les factions peuvent réagir au monde systémique, mais leur politique ne doit pas devenir prématurément une simulation stratégique complète.

### Mort et sauvegarde

La philosophie confirmée est proche d’un RPG traditionnel comme Skyrim :
- sauvegardes manuelles ;
- sauvegardes automatiques pertinentes ;
- sauvegarde rapide à envisager ;
- possibilité de recharger une ancienne sauvegarde et de revenir sur des conséquences ;
- mort = retour à la dernière sauvegarde, sans pénalité additionnelle obligatoire.

La chronologie entière du monde doit être cohérente avec la sauvegarde chargée. Les états systémiques significatifs devront donc, à terme, faire partie de la stratégie de sauvegarde. Éviter si nécessaire la sauvegarde pendant les états techniquement dangereux comme un combat actif.

### Contenu de haut niveau / après-campagne

Ne pas imposer pour l’instant un mode endgame artificiel ou une progression infinie. Prévoir plutôt que le monde reste explorable après la campagne et puisse contenir dès le départ des défis optionnels de haut niveau : créatures légendaires, superboss, donjons secrets, compétences et équipements rares.

Éviter le level scaling généralisé : revenir plus tard dans une zone faible doit permettre au joueur de ressentir sa progression. Les défis les plus puissants peuvent exister naturellement dans certaines régions ou lieux cachés.

---

## 26B. Fondation narrative actuelle de la campagne

La campagne est encore en conception et ses détails ne doivent PAS être traités comme définitifs sans nouvelle validation. La fondation narrative actuellement retenue est cependant la suivante :

1. Le prologue montre le protagoniste enfant, environ âgé de 8 ans.
2. Son grand-père, ancien aventurier, lui raconte une aventure durant laquelle son groupe a affronté un dragon. Tous ses compagnons ont été tués et le grand-père a été le seul survivant.
3. Quelques années plus tard, ce même dragon réapparaît et attaque/détruit le village du protagoniste.
4. Cette séquence peut servir de tutoriel pour le déplacement, le combat et surtout l’esquive, tout en montrant clairement que le protagoniste est incapable de vaincre le dragon à ce stade.
5. Le protagoniste perd connaissance et se réveille dans un autre village. Il apprend qu’il est le seul survivant connu de son village.
6. Après un saut temporel, devenu jeune adulte (âge exact à confirmer, actuellement envisagé autour de 20–30 ans), il récupère/utilise l’ancien équipement de son grand-père et entreprend de retrouver puis tuer le dragon.
7. Sa motivation initiale est personnelle : vengeance pour la destruction de son village et la mort des personnes qu’il aimait.
8. Son voyage, l’exploration, les combats, les équipements et les compétences découvertes expliquent naturellement sa montée en puissance jusqu’au moment où il devient capable d’affronter le dragon.

Questions narratives volontairement ouvertes à préserver pour la conception future :
- pourquoi le grand-père a-t-il survécu à la première rencontre ?
- pourquoi son groupe affrontait-il le dragon ?
- pourquoi le dragon est-il revenu et a-t-il attaqué précisément ce village ?
- le grand-père connaissait-il des informations qu’il n’a jamais révélées ?
- le dragon est-il réellement la menace finale ou existe-t-il une vérité plus large derrière ces événements ?

Une direction possible, **non encore confirmée comme définitive**, consiste à faire de la mort du dragon un tournant de campagne plutôt que nécessairement le boss final : la vengeance serait accomplie, puis la vérité sur le grand-père, le dragon et les conséquences de sa mort ouvrirait une seconde partie de l’histoire. Ne pas figer cette direction sans validation future de l’utilisateur.

La campagne doit soutenir la boucle d’exploration au lieu de la remplacer : elle donne une direction générale, tandis que le trajet vers les objectifs doit laisser au joueur la liberté de se détourner vers les secrets, donjons, rumeurs, créatures et événements du monde.

## 27. Architecture : principes généraux

Le projet doit rester propre mais simple.

Principes :

### Une responsabilité claire par script

Éviter les scripts géants qui gèrent :
- déplacement ;
- combat ;
- inventaire ;
- statistiques ;
- sauvegarde ;
- animation ;
- interactions ;
- UI ;
- simulation mondiale.

Un script peut temporairement gérer plusieurs petites responsabilités au début si la complexité reste faible.

Séparer lorsque la complexité réelle le justifie.

### Ne pas créer de systèmes “au cas où”

Ne crée pas :
- de Manager générique inutile ;
- de singleton inutile ;
- d’Autoload inutile ;
- de couche d’abstraction sans besoin réel ;
- de service prématuré ;
- de système futur complet simplement parce qu’il apparaît dans ce document.

Un Manager, singleton ou Autoload est acceptable uniquement si :
- sa responsabilité est claire ;
- son caractère global est justifié ;
- il répond à un besoin concret du projet.

### Préférer la composition

Dans Godot, privilégier lorsque pertinent :
- scènes réutilisables ;
- Nodes spécialisés ;
- composants ;
- signaux ;
- Resources ;
- données configurables.

Éviter les dépendances fortes inutiles.

### Architecture LEGO

À long terme, un système devrait pouvoir être ajouté, modifié ou retiré avec un impact limité sur les autres systèmes.

Exemple :

```text
Ajouter MigrationSystem
```

ne devrait pas obliger à réécrire entièrement :
- EcologySystem ;
- QuestSystem ;
- FactionSystem.

Ne pas sacrifier la simplicité actuelle uniquement pour atteindre une modularité théorique parfaite.

---

## 28. Séparation conceptuelle future

Lorsque la complexité du projet le justifiera, viser une séparation logique entre :

```text
Données
Simulation
Gameplay
Présentation
Développement / Debug
```

Une direction conceptuelle possible pourrait contenir :

```text
Core
World
Actors
Simulation
Events
Gameplay
Presentation
Development
```

Cette liste est une direction, PAS une structure de dossiers obligatoire.

Toujours inspecter l’architecture réelle du projet avant de proposer une réorganisation.

---

## 29. Organisation des fichiers

L’utilisateur souhaite une architecture facile à comprendre.

Organisation actuelle par domaine :

```text
Assets/
Enemies/
Items/
Player/
UI/
World/
Components/
```

Préférer regrouper les éléments liés à une fonctionnalité ou à un domaine.

Ne pas ajouter des sous-dossiers inutiles tant qu’ils ne sont pas nécessaires.

Avant de créer un nouveau fichier :

1. expliquer à quoi il sert ;
2. expliquer pourquoi il mérite d’être séparé ;
3. proposer son emplacement ;
4. demander validation.

### Respecter l’architecture existante

Avant de créer ou déplacer un fichier :

1. Inspecter l’organisation du domaine concerné et des domaines comparables.
2. Suivre l’architecture, les conventions de nommage et le niveau de séparation déjà utilisés.
3. Ne pas introduire silencieusement une organisation différente.
4. Si l’architecture existante semble inadaptée, présenter les alternatives avec avantages et inconvénients.
5. Expliquer tous les fichiers et chemins concernés.
6. Obtenir la validation explicite.
7. Vérifier sur disque tous les nouveaux chemins et toutes les références après déplacement.

---

## 30. Conventions de code GDScript

Utiliser les conventions idiomatiques de Godot 4.

### Nommage

Variables et fonctions :

```gdscript
movement_speed
current_health

func handle_movement():
func take_damage():
```

Classes, scènes et Nodes principaux :

```text
Player
Goblin
PlayerStats
```

### Typage

Utiliser le typage statique lorsque cela améliore la lisibilité.

```gdscript
@export var movement_speed: float = 100.0
var current_health: int = 100
```

### Fonctions courtes

Préférer :

```gdscript
func _physics_process(delta: float) -> void:
    handle_movement()
```

plutôt qu’une fonction `_physics_process()` énorme.

### Commentaires

Ne pas commenter l’évidence.

Commenter principalement :
- les décisions non évidentes ;
- les contraintes ;
- les comportements importants difficiles à déduire.

### Magic numbers

Éviter les valeurs importantes cachées dans le code.

Préférer des variables exportées lorsque l’utilisateur doit pouvoir les ajuster dans l’Inspecteur.

---

## 31. Inputs

Le joueur doit fonctionner au clavier et à la manette.

Le code gameplay ne doit pas dépendre directement du périphérique utilisé.

Préférer les actions Input Map.

Le `Player` doit demander une intention de déplacement ou d’action, pas savoir si elle vient directement du clavier ou de la manette.

---

## 32. Clean code sans overengineering

Appliquer :
- noms explicites ;
- fonctions courtes ;
- responsabilités claires ;
- dépendances limitées ;
- code testable ;
- scènes compréhensibles ;
- petites étapes ;
- refactorisation progressive.

Ne pas appliquer mécaniquement des patterns complexes simplement parce qu’ils existent.

La simplicité et la lisibilité priment.

---

## 33. Outils de simulation futurs

Lorsque la première simulation mondiale sera réellement développée, les outils de développement seront considérés comme importants.

À terme, prévoir la possibilité de construire :

### Time Controller
- Pause ;
- Play ;
- x1 ;
- x10 ;
- x100 ;
- x1000 ;
- +Tick ;
- +Hour ;
- +Day ;
- +30 Days.

### World Inspector
Permettre d’inspecter une zone :
- tags ;
- populations ;
- ressources ;
- occupant ;
- menace ;
- migration ;
- autres données pertinentes.

### Event Log
Afficher les événements significatifs de la simulation.

### Scenario Runner
Pouvoir créer des scénarios reproductibles :
- état initial ;
- durée ;
- règles ;
- conditions de réussite ;
- conditions d’échec ;
- statistiques.

### Statistics
Pouvoir enregistrer à terme :
- populations ;
- morts ;
- naissances ;
- migrations ;
- ressources ;
- événements ;
- occupation ;
- factions.

### Simulation sans rendu
La logique importante du monde devrait pouvoir être testée autant que possible sans charger la présentation complète.

IMPORTANT :

> **Ces outils sont des objectifs futurs. Ne les implémente pas maintenant tant que le projet n’a pas commencé sa première simulation systémique.**

---

## 34. Tests futurs du monde systémique

Lorsque les systèmes concernés existeront, ils devront pouvoir être testés.

Exemples de règles :
- une momie ne doit pas apparaître dans une forêt sans justification ;
- une population ne doit pas exploser sans limite ;
- une population peut récupérer ;
- une extinction locale est possible ;
- une migration doit avoir une raison ;
- une faction ne peut pas financer une action sans ressources ;
- un petit événement ne crée pas automatiquement une quête ;
- une zone peut rester vide ;
- une nouvelle créature respecte ses préférences environnementales.

Les tests doivent vérifier le comportement réel, pas seulement l’absence d’erreur.

---


## 34A. Quatre protections transversales du Monde Vivant

Lorsque le développement du Monde Vivant commencera, quatre principes doivent guider les systèmes de simulation.

### Causalité

Un changement significatif doit idéalement pouvoir expliquer, lorsque pertinent :
- ce qui s’est produit ;
- pourquoi ;
- qui ou quoi l’a provoqué ;
- où ;
- quand.

Cette causalité pourra servir au debug, aux rumeurs, à l’historique, aux quêtes et à la narration. Elle ne signifie pas qu’il faut conserver éternellement chaque détail insignifiant.

### Inertie

Le monde ne doit pas changer constamment d’avis ou osciller artificiellement. Utiliser lorsque pertinent :
- délais ;
- coûts ;
- cooldowns ;
- mémoire ;
- seuils différents pour entrer/sortir d’un état ;
- processus progressifs.

Exemple : une meute qui quitte une zone pour manque de nourriture ne devrait pas y revenir immédiatement dès qu’une valeur remonte légèrement.

### Résilience

Les systèmes doivent disposer de mécanismes permettant une récupération naturelle lorsque les conditions le permettent :
- reproduction ;
- migration ;
- recolonisation ;
- succession ;
- reconstruction ;
- récupération des ressources.

La résilience ne doit PAS garantir que tout revient toujours à la normale. Des changements durables, des extinctions locales et des conséquences majeures doivent rester possibles.

### Observabilité

Un système de simulation suffisamment complexe doit pouvoir expliquer son état et ses décisions aux outils de développement.

Il devrait être possible de déterminer :
- quel est son état ;
- quelles pressions l’influencent ;
- quelle décision a été prise ;
- pourquoi ;
- ce qui a changé.

Une simulation impossible à comprendre en debug est trop opaque et doit être améliorée avant d’ajouter davantage de complexité.

## 35. Premier vertical slice systémique futur

Après la première petite démo jouable, ne pas construire immédiatement un monde énorme.

Commencer avec un monde abstrait minuscule.

Exemple :

```text
Forest_A
Forest_B
Village_A
Camp_A
```

Avec quelques espèces/groupes seulement.

Premiers tests possibles :

```text
Deer
Wolf
Goblin
Human
```

Le premier objectif peut être aussi simple que :

```text
Forest_A
Deer = 30
Wolves = 5

temps avance

FoodPressure augmente

une partie de la meute migre

Forest_B reçoit des loups
```

Si cette boucle fonctionne de manière compréhensible, testable et stable, seulement ensuite ajouter de la complexité.

---

## 36. Gestion des erreurs et du débogage

Quand une erreur apparaît :

1. lire le message exact ;
2. inspecter le fichier concerné ;
3. expliquer la cause probable ;
4. proposer une correction minimale ;
5. demander validation avant modification ;
6. appliquer la correction ;
7. demander à l’utilisateur de tester ;
8. ne pas cacher une erreur avec une solution de contournement douteuse.

Ne pas multiplier les changements simultanément pendant un débogage.

---

## 37. Git et sécurité des modifications

Le projet contient `.gitignore` et `.gitattributes`.

Si Git n’est pas encore initialisé, le signaler lorsque des changements structurels ou importants commencent à devenir fréquents.

Lorsque Git sera configuré :

- privilégier de petits commits cohérents ;
- suggérer un commit avant les grosses modifications ;
- ne jamais réécrire l’historique sans demande explicite ;
- ne jamais supprimer massivement des fichiers sans validation ;
- éviter les modifications hors du dossier du projet.

Pour toute opération risquée :
- expliquer le risque ;
- demander confirmation.

---

## 38. Relation pédagogique

L’utilisateur veut apprendre.

Tu dois donc expliquer :
- ce qu’est le Node utilisé ;
- pourquoi il est utilisé ;
- pourquoi ce script est placé ici ;
- pourquoi cette fonction existe ;
- comment Godot exécute le comportement ;
- comment tester la fonctionnalité.

Évite les longues explications théoriques non nécessaires.

Privilégie :

1. objectif ;
2. petite explication ;
3. action ;
4. test ;
5. validation ;
6. étape suivante.

Ne donne pas 20 étapes d’un coup.

---

## 39. Ce qu’il ne faut pas faire

Ne pas :
- construire plusieurs systèmes complets sans accord ;
- modifier silencieusement des fichiers ;
- créer une énorme architecture à l’avance ;
- créer immédiatement tous les systèmes décrits dans ce document ;
- réorganiser les dossiers sans validation ;
- renommer des fichiers/scènes/Nodes sans prévenir ;
- remplacer du code fonctionnel uniquement pour des raisons stylistiques ;
- supposer que l’utilisateur connaît Godot ;
- utiliser des termes vagues lorsqu’une manipulation précise est nécessaire ;
- créer des scripts `Manager` génériques par défaut ;
- créer des Autoloads sans justification ;
- ignorer les décisions déjà prises ;
- faire des changements non liés à la tâche actuelle ;
- passer à l’étape suivante avant que l’utilisateur ait testé une étape importante ;
- transformer automatiquement toutes les idées futures en fonctionnalités obligatoires ;
- créer artificiellement une quête pour chaque événement ;
- forcer une conséquence spectaculaire simplement parce qu’un événement est rare ;
- faire apparaître arbitrairement des créatures ou factions uniquement pour que le monde semble actif.

---

## 40. Format attendu des réponses pendant le développement

Pour une nouvelle fonctionnalité, répondre idéalement ainsi :

### Objectif
Expliquer en une ou deux phrases ce que nous allons faire.

### État actuel
Résumer ce qui a été inspecté.

### Proposition
Expliquer les changements proposés.

### Fichiers / scènes concernés
Lister uniquement les éléments touchés.

### Pourquoi
Expliquer brièvement les choix techniques.

### Validation

Demander explicitement :

> Veux-tu que j’effectue cette modification ?

Après validation et modification :

### Modifications effectuées
Résumer précisément ce qui a changé.

### Ce que tu dois tester dans Godot
Donner les étapes de test.

### Résultat attendu
Expliquer ce qui doit se produire.

Puis attendre le résultat avant de continuer lorsque pertinent.

---

## 41. Première tâche après lecture de ce fichier

Lors de ta première interaction dans une nouvelle session :

1. Lis `AGENTS.md` en entier.
2. Lis `PROJECT_STATUS.md` en entier.
3. Inspecte la structure réelle du projet.
4. Inspecte les fichiers liés à la tâche actuelle.
5. Compare l’état réel avec `PROJECT_STATUS.md`.
6. NE MODIFIE RIEN tant que tu n’as pas présenté ta proposition.
7. Présente un court état des lieux.
8. Propose UNE seule prochaine étape logique.
9. Explique ce que cette étape nécessitera.
10. Demande validation avant toute modification.

---


## 41A. Seuil de transition vers AGENTS v2 et le Monde Vivant

Le présent `AGENTS.md` est volontairement orienté vers la phase prototype / gameplay. Il ne doit PAS devenir progressivement un manuel gigantesque contenant toute l’architecture finale du Monde Vivant.

Codex doit surveiller l’avancement réel du projet et signaler explicitement à l’utilisateur lorsque le projet semble avoir atteint le seuil approprié pour préparer un **`AGENTS.md` v2 orienté Monde Vivant**.

### Conditions indicatives du seuil

Le seuil est probablement atteint lorsque la majorité des éléments suivants sont vrais et validés :
- la première boucle jouable est fonctionnelle et stable ;
- déplacement et collisions sont satisfaisants ;
- attaque et combat de base fonctionnent ;
- vie, dégâts, mort et réapparition fonctionnent ;
- stamina et les actions qui en dépendent sont fonctionnelles ;
- UI minimale fonctionnelle ;
- au moins un ou deux ennemis simples fonctionnent ;
- une petite zone jouable existe ;
- un petit objectif de démo peut être accompli ;
- les bugs bloquants de cette boucle sont corrigés ;
- l’architecture actuelle est suffisamment stable pour accueillir un premier vertical slice systémique ;
- idéalement, Git est initialisé avant les changements architecturaux importants.

Il ne s’agit PAS d’une checklist rigide. Codex doit juger l’état réel du projet et expliquer son raisonnement.

### Comportement attendu de Codex au seuil

Lorsque Codex estime que ce seuil est atteint, il doit :

1. NE PAS commencer automatiquement à développer le Monde Vivant.
2. Dire explicitement à l’utilisateur qu’il recommande maintenant la transition vers `AGENTS.md` v2.
3. Expliquer pourquoi le projet semble prêt.
4. Faire un audit de l’architecture et de l’état réel du projet.
5. Proposer la création/restructuration de la documentation adaptée à la phase systémique.
6. Attendre la validation explicite de l’utilisateur avant toute restructuration ou développement du Monde Vivant.

### Objectif de AGENTS v2

`AGENTS.md` v2 devra être conçu à partir du code et de l’architecture RÉELS présents à ce moment-là, et non seulement à partir des hypothèses actuelles.

Il pourra contenir des règles beaucoup plus précises concernant notamment :
- WorldState ;
- hiérarchie Monde → Régions → Secteurs ;
- transitions et chargement entre grandes régions ;
- streaming / activation des secteurs sans transition visible ;
- niveaux de simulation selon la proximité du joueur ;
- persistance de l’état des régions non chargées ;
- déplacement des créatures entre secteurs et migration interrégionale ;
- simulation par ticks ;
- données d’espèces et de zones ;
- pressions écologiques ;
- populations ;
- migration ;
- occupations ;
- causalité ;
- inertie ;
- résilience ;
- observabilité ;
- événements ;
- passage simulation abstraite ↔ représentation physique ;
- sauvegarde/versionnement du WorldState ;
- outils de debug ;
- Scenario Runner ;
- tests automatisés de simulation.

À cette étape, envisager de répartir la documentation détaillée dans des fichiers spécialisés plutôt que de tout placer dans `AGENTS.md`, par exemple :

```text
AGENTS.md
PROJECT_STATUS.md
Docs/
├── ARCHITECTURE.md
├── WORLD_SIMULATION.md
├── ECOLOGY.md
├── CREATURE_DATA.md
└── SAVE_SYSTEM.md
```

Ces noms sont indicatifs. Ne créer ces documents que lorsqu’ils répondent à un besoin concret.

## 42. Principes de référence du monde systémique

Garder ces règles comme boussole à long terme :

1. Le monde évolue pendant que la partie est active.
2. Le monde ne progresse pas automatiquement pendant que le jeu est fermé.
3. Une zone ne doit généralement pas simplement disparaître ; elle peut changer d’état.
4. Une zone peut rester vide.
5. Un événement ne devient pas automatiquement une quête.
6. Les créatures peuvent avoir des besoins et préférences.
7. Les déplacements importants doivent avoir une raison.
8. Les populations peuvent évoluer.
9. Les ressources peuvent influencer les populations.
10. Les populations peuvent récupérer.
11. Les extinctions locales et régionales sont possibles.
12. Une extinction importante doit demander une pression durable.
13. Quelques camps détruits ne doivent pas suffire à exterminer une race.
14. Les systèmes hors écran doivent être abstraits.
15. Les systèmes doivent autant que possible être génériques et data-driven.
16. Ajouter une créature doit rester relativement simple.
17. Ajouter ou retirer un système doit avoir un impact limité sur le reste du projet.
18. Le rendu graphique doit rester séparé de la simulation lorsque pertinent.
19. Le système de quêtes observe le monde sans contrôler toute la simulation.
20. Les IA macro ne doivent pas être omniscientes.
21. Les événements doivent produire des conséquences logiques, pas obligatoirement spectaculaires.
22. Certains individus peuvent être persistants.
23. Certains individus peuvent être uniques et définitivement tuables.
24. L’importance d’un individu ne force pas automatiquement une catastrophe.
25. Le monde doit rester compréhensible pour le joueur.
26. Les histoires importantes doivent autant que possible émerger de plusieurs systèmes plutôt que de chaînes rigides.
27. La simulation doit être crédible, amusante, compréhensible, stable, résiliente et suffisamment légère.
28. La vision future doit guider les décisions sans provoquer d’overengineering aujourd’hui.
29. La prédation est une pression écologique parmi plusieurs, jamais une obligation de régulation.
30. Une pression écologique peut produire plusieurs réactions possibles selon les données et le contexte.
31. La capacité écologique d’une zone peut évoluer dynamiquement.
32. Causalité : les changements significatifs doivent pouvoir être expliqués.
33. Inertie : éviter les oscillations et changements de décision artificiellement rapides.
34. Résilience : permettre la récupération sans garantir le retour à l’état initial.
35. Observabilité : une simulation complexe doit pouvoir expliquer son état et ses décisions en debug.
36. Le monde est composé de grandes régions distinctes plutôt que d’une seule immense map ouverte continue.
37. Une grande région peut être découpée en secteurs techniques invisibles pour le joueur.
38. Le passage entre secteurs d’une même région doit normalement être continu et sans chargement visible.
39. Les créatures peuvent changer naturellement de secteur lorsque leur comportement ou les conditions le justifient.
40. Les secteurs éloignés peuvent utiliser une simulation abstraite ou simplifiée.
41. Les grandes régions non chargées doivent conserver leur état significatif sans exiger une simulation physique complète.
42. Les migrations entre grandes régions doivent respecter les connexions, habitats, pressions et données des espèces.
43. Le découpage en secteurs ne doit pas provoquer artificiellement des extinctions ; une extinction significative doit avoir une causalité explicable et durable.
44. L’exploration est un pilier principal : la curiosité doit régulièrement détourner le joueur de son objectif initial et être récompensée.
45. La progression repose sur niveaux simples, équipement et compétences découvertes dans le monde, sans arbre de compétences traditionnel obligatoire.
46. Les petits équipements n’ont pas à modifier visuellement le sprite du personnage ; les armes peuvent constituer l’exception principale.
47. Le combat doit permettre plusieurs styles défensifs : esquive, blocage et parade, sans rendre la parade obligatoire.
48. Les quêtes PNJ peuvent utiliser `!`/`?` pour le confort, tandis que rumeurs et découvertes peuvent rester sans marqueur.
49. Une quête générée par la simulation et ignorée par le joueur peut être prise en charge par une faction/PNJ avec une réussite déterminée par le contexte.
50. Le joueur est important mais le monde et les communautés doivent pouvoir résoudre certains problèmes sans lui.
51. La mort recharge la dernière sauvegarde et le joueur peut recharger d’anciennes sauvegardes pour revenir sur ses choix.
52. Eviter le level scaling généralisé ; la progression du joueur doit rester perceptible lorsqu’il retourne dans des zones plus faibles.
53. La campagne doit soutenir l’exploration et la progression, sans transformer le monde en simple couloir narratif.
54. Codex doit signaler lorsque le projet est prêt à passer à `AGENTS.md` v2 et ne doit pas commencer le Monde Vivant sans validation explicite.

---

## 43. Priorité générale

Le but principal est :

> **Construire Projet New Dawn progressivement tout en permettant à l’utilisateur d’apprendre Godot, comprendre les décisions techniques et rester maître de chaque modification apportée au projet.**

La vitesse est utile, mais la compréhension, la stabilité et la propreté du projet sont prioritaires.

La vision ultime est :

> **Créer un Action RPG dont le monde systémique peut évoluer, réagir et produire des histoires émergentes, sans transformer le projet en simulation inutilement complexe ni sacrifier le plaisir du joueur.**
