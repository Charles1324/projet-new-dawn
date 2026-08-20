# Vision de gameplay — Projet New Dawn

Ce document rassemble les directions de design confirmées. Elles guident les décisions futures sans imposer leur implémentation immédiate.

## Identité du jeu

Projet New Dawn vise un Action RPG 2D top-down combinant :

- exploration libre de grandes régions distinctes ;
- combat en temps réel, fluide et lisible ;
- progression par niveaux, équipements et compétences découvertes ;
- campagne principale donnant une direction ;
- monde systémique capable de produire des conséquences et des histoires émergentes.

Le monde systémique doit servir l’expérience de jeu, pas transformer le projet en simulation inutilement complexe.

## Boucle principale

```text
Explorer
→ remarquer un élément intéressant
→ investiguer
→ découvrir
→ interagir, combattre ou résoudre
→ obtenir une récompense
→ progresser
→ observer éventuellement une conséquence
→ poursuivre l’exploration
```

La route mène le joueur vers ses objectifs, tandis que le monde autour lui donne des raisons de la quitter.

La curiosité peut être récompensée par des secrets, ruines, grottes, énigmes, rencontres, donjons, mini-boss, créatures rares, équipements, compétences, lore et événements.

### Guidage de l’exploration et carte

La carte ne doit généralement pas révéler à l’avance les points d’intérêt qui n’ont pas encore été découverts.

Les rumeurs, PNJ et indices peuvent fournir une direction, une description ou une zone approximative plutôt qu’un GPS précis. Une découverte peut apparaître sur la carte après avoir été trouvée. Le joueur devrait idéalement pouvoir placer ses propres marqueurs afin de conserver ses pistes et organiser son exploration.

Le guidage doit rester suffisamment clair pour éviter une recherche arbitraire, tout en laissant au joueur le plaisir d’observer et de découvrir.

## Monde et régions

Le jeu n’est pas conçu comme une unique immense carte continue. Il doit proposer plusieurs grandes régions distinctes, éventuellement séparées par une transition visible. Une région pourra être divisée en secteurs techniques continus et invisibles pour le joueur.

Les forêts doivent paraître denses tout en restant largement traversables. La collision utile d’un arbre correspond principalement à son tronc ; la couronne sert surtout à la densité visuelle.

## Progression

La progression repose sur trois axes :

- les niveaux améliorent principalement les ressources fondamentales comme la vie, l’endurance et le mana ;
- l’équipement apporte puissance et spécialisation ;
- les compétences découvertes ouvrent de nouvelles possibilités de gameplay.

Le jeu ne repose pas sur des classes rigides ni sur un arbre de compétences traditionnel obligatoire. Le style du joueur émerge de ses armes, équipements et compétences choisies.

Éviter le level scaling généralisé : le retour dans une zone plus faible doit rendre la progression perceptible.

## Équipement

Les équipements portés sont principalement de petites pièces ou artefacts : anneaux, talismans, amulettes, reliques, brassards ou équivalents. Ils ne doivent pas exiger de modifier l’apparence du personnage.

Les armes sont l’exception principale. Elles peuvent être visibles et leurs familles doivent modifier réellement le rythme du combat. Lorsque pertinent, séparer visuellement l’arme du sprite du personnage afin de limiter la production d’animations.

Privilégier des propriétés et synergies mémorables plutôt qu’une simple succession de valeurs supérieures.

## Combat

Le socle visé comprend conceptuellement :

- déplacement libre ;
- orientation indépendante du déplacement ;
- attaques dépendant de la famille d’arme ;
- esquive universelle ;
- blocage ;
- parade parfaite optionnelle et plus exigeante ;
- quelques compétences actives équipées, avec un ordre de grandeur actuel d’environ quatre à valider par prototype ;
- vie, endurance et mana ;
- stagger ou rupture de posture à prototyper ultérieurement.

La parade ne doit pas devenir obligatoire. Plusieurs styles défensifs doivent rester viables.

Les attaques de base ne doivent pas nécessairement consommer d’endurance. Privilégier cette ressource pour l’esquive, la défense et les actions physiques puissantes afin d’éviter un rythme de combat trop passif.

## Structure du contenu d’exploration

Combiner plusieurs échelles de découvertes :

- petites découvertes fréquentes et courtes ;
- découvertes intermédiaires comme les grottes, mini-donjons, mini-boss, énigmes et événements ;
- découvertes majeures rares comme les donjons importants, boss secrets, créatures légendaires et lieux uniques.

Le contenu conçu à la main reste central. La simulation peut modifier certaines occupations, rencontres et situations, mais elle ne doit pas remplacer le level design par une génération procédurale générique.

Plus un secret est difficile à découvrir, plus sa récompense doit être intéressante, sans devoir être strictement plus puissante.

## Villages et PNJ

Préférer des villages ayant une identité et une fonction claires plutôt qu’une accumulation de lieux génériques.

Les PNJ importants peuvent avoir des routines simples — travail, maison, auberge ou équivalent — et réagir à certains changements significatifs sans exiger une simulation sociale exhaustive.

Les professions peuvent servir de sources d’information cohérentes : chasseurs pour la faune, mineurs pour les montagnes, herboristes pour les plantes, aubergistes pour les rumeurs, etc.

## Quêtes et campagne

Le jeu combine une grande trame narrative, un monde systémique et des histoires émergentes. La campagne doit soutenir l’exploration sans transformer le monde en couloir narratif.

Les quêtes données directement par des PNJ peuvent utiliser `!` pour une nouvelle quête et `?`, ou une convention équivalente, lorsqu’une quête peut être finalisée. Ces marqueurs facilitent l’acceptation et la remise sans nécessairement fournir un GPS précis vers chaque objectif.

Distinguer conceptuellement :

- **quête** : demande explicite ;
- **rumeur** : information pouvant conduire à une découverte ;
- **découverte** : mystère ou piste trouvé directement dans le monde.

Les quêtes narratives conçues à la main peuvent attendre le joueur. Les situations et quêtes issues de la simulation peuvent évoluer sans lui.

Tous les événements du monde ne sont pas des quêtes. Une situation ignorée par le joueur peut évoluer, disparaître ou être prise en charge par une faction ou un PNJ selon le contexte.

### Résolution autonome des situations systémiques

Lorsqu’un problème systémique produit une quête et que le joueur l’ignore pendant un certain temps de jeu, une faction ou un groupe de PNJ approprié peut tenter de le résoudre.

Le résultat ne doit pas dépendre d’un hasard uniforme. Il peut prendre en compte la compétence du groupe, la nature et la gravité de la menace, les ressources disponibles, l’état de la communauté, l’accessibilité et les informations possédées.

La résolution hors écran peut rester abstraite. En cas de réussite, le problème réel est réduit ou résolu et le monde peut en montrer les traces. En cas d’échec, il peut persister, s’aggraver ou contribuer à une crise.

Le joueur est important, mais le monde ne dépend pas exclusivement de lui.

### Réactions des factions

Préférer des réactions causales et proportionnées aux actions significatives plutôt qu’une dépendance obligatoire à une barre de réputation visible. Les conséquences peuvent être personnelles, locales ou majeures. Ne pas transformer prématurément ces réactions en simulation politique exhaustive.

## Mort et sauvegarde

La philosophie confirmée est proche d’un RPG traditionnel :

- sauvegardes manuelles ;
- sauvegardes automatiques pertinentes ;
- sauvegarde rapide à envisager ;
- possibilité de recharger une ancienne sauvegarde et de revenir sur certaines conséquences ;
- mort entraînant le retour à la dernière sauvegarde, sans pénalité supplémentaire obligatoire.

La chronologie complète du monde doit être cohérente avec la sauvegarde chargée. Les états systémiques significatifs devront donc faire partie de la stratégie de sauvegarde. La sauvegarde pourra être empêchée pendant certains états techniquement dangereux, comme un combat actif, si cela devient nécessaire.

La réapparition locale actuelle appartient uniquement au prototype de combat.

## Contenu de haut niveau et après-campagne

Ne pas imposer pour l’instant un endgame artificiel ou une progression infinie. Le monde devrait plutôt rester explorable après la campagne et pouvoir contenir dès le départ des défis optionnels de haut niveau : créatures légendaires, superboss, donjons secrets, compétences et équipements rares.

Les défis les plus puissants peuvent exister naturellement dans certaines régions ou certains lieux cachés. Éviter le level scaling généralisé afin que le joueur ressente sa progression lorsqu’il retourne dans une zone plus faible.

## Fondation narrative actuelle

La campagne est encore en conception. Les détails suivants forment une base retenue, mais ne doivent pas être considérés comme définitifs sans nouvelle validation :

1. Le prologue montre le protagoniste enfant, autour de huit ans.
2. Son grand-père, ancien aventurier, raconte comment son groupe a affronté un dragon. Tous ses compagnons ont été tués et il fut le seul survivant.
3. Quelques années plus tard, ce dragon réapparaît et détruit le village du protagoniste.
4. Cette séquence peut servir de tutoriel pour le déplacement, le combat et surtout l’esquive, tout en montrant que le protagoniste ne peut pas encore vaincre le dragon.
5. Le protagoniste perd connaissance et se réveille dans un autre village, où il apprend qu’il est le seul survivant connu de son village.
6. Après un saut temporel, devenu jeune adulte — âge exact à confirmer — il récupère ou utilise l’ancien équipement de son grand-père et part retrouver le dragon.
7. Sa motivation initiale est la vengeance pour la destruction de son village et la mort de ses proches.
8. L’exploration, les combats, les équipements et les compétences découvertes expliquent progressivement sa capacité à affronter le dragon.

Questions narratives volontairement ouvertes :

- Pourquoi le grand-père a-t-il survécu à la première rencontre ?
- Pourquoi son groupe affrontait-il le dragon ?
- Pourquoi le dragon est-il revenu et a-t-il attaqué précisément ce village ?
- Le grand-père connaissait-il des informations qu’il n’a jamais révélées ?
- Le dragon est-il réellement la menace finale ou cache-t-il une vérité plus large ?

Une possibilité non confirmée consiste à faire de la mort du dragon un tournant plutôt que le boss final : la vengeance serait accomplie, puis la vérité sur le grand-père, le dragon et les conséquences de sa mort ouvrirait une seconde partie. Ne pas figer cette direction sans validation future.

La campagne doit soutenir l’exploration plutôt que la remplacer. Elle donne une direction générale, tandis que le trajet laisse au joueur la liberté de poursuivre secrets, donjons, rumeurs, créatures et événements.

## Première démo

La première démo doit rester petite : personnage contrôlable, clavier et manette, collisions, caméra, petite zone, combat, vie, stamina, esquive ou sprint, quelques ennemis, UI, interactions simples et objectif court.

Le prototype actuel valide une première boucle de combat. Les prochaines améliorations doivent consolider cette boucle avant d’introduire des systèmes massifs.
