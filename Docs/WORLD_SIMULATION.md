# Monde systémique — Projet New Dawn

Ce document décrit une fondation future confirmée. Il ne constitue pas l’autorisation de développer maintenant le système complet.

## Intention centrale

Le monde doit pouvoir évoluer avec ou sans intervention directe du joueur pendant que la partie est active, et produire des histoires émergentes plutôt que seulement des chaînes entièrement scriptées.

Un lieu doit généralement pouvoir changer d’état plutôt que simplement être actif ou détruit :

```text
Camp occupé
→ camp abandonné
→ reste vide, est recolonisé ou accueille un nouvel occupant compatible
```

Une zone peut rester vide. Un événement ne devient jamais automatiquement une quête.

## Séparation de l’état et du rendu

À terme, l’état significatif du monde devra exister indépendamment des scènes physiques chargées :

```text
WorldState
├── régions et secteurs
├── populations
├── occupations
├── factions
├── ressources
├── événements
├── acteurs persistants
└── historique utile
```

Les scènes Godot représentent cet état ; elles ne doivent pas en être l’unique source de vérité.

Ne pas créer un énorme `WorldState` avant qu’un premier prototype systémique concret le justifie.

## Monde, régions et secteurs

```text
Monde
├── Région A
│   ├── Secteur A1
│   └── Secteur A2
└── Région B
```

- Une grande région est une frontière géographique et systémique importante.
- Un passage entre grandes régions peut utiliser une transition visible.
- Les secteurs internes servent au chargement, à l’organisation et aux niveaux de simulation.
- Le passage entre secteurs voisins d’une même région doit normalement être continu.
- Une région non chargée conserve son état significatif : populations, ressources, occupations, lieux importants, individus persistants, êtres uniques vivants ou morts, conséquences du joueur, pressions pertinentes et historique minimal utile.

Les déplacements entre grandes régions doivent respecter les connexions, habitats, ressources, pressions et données des espèces.

## Niveaux de simulation

Ne pas simuler précisément ce que le joueur ne peut pas percevoir.

```text
Proche du joueur
→ Nodes, collisions, combat et IA locale

Secteurs éloignés de la région active
→ groupes, populations, besoins et intentions simplifiés

Autres régions
→ état persistant, simulation très réduite ou mise en sommeil
```

Le monde évolue uniquement pendant que la partie est active. Fermer le jeu ne déclenche pas une longue simulation hors connexion au prochain chargement.

## Créatures et données

Le projet doit pouvoir accueillir de nombreux types de créatures sans accumuler des conditions spécialisées par espèce.

Lorsqu’un nombre suffisant de créatures le justifiera, privilégier des données décrivant notamment :

- habitats préférés et évités ;
- besoins et alimentation ;
- capacités et comportement général ;
- relations et faction ;
- rareté et contraintes d’apparition.

Les zones pourront exposer un petit nombre de tags environnementaux utiles. Ne pas multiplier les tags avant un besoin concret.

## Populations et individus

Le système devra distinguer :

- une population abstraite, sans identité pour chaque membre ;
- un individu persistant avec son propre état ;
- un être unique ou légendaire pouvant mourir définitivement.

L’importance d’un individu ne force pas automatiquement une quête ou une catastrophe.

## Pressions écologiques

La logique future doit rester générique, explicable et indépendante du rendu :

```text
État de l’environnement
→ pressions
→ état et viabilité d’une population
→ réactions possibles
→ actions et conséquences
→ nouvel état du monde
```

Les pressions peuvent inclure nourriture, eau, habitat, territoire, densité, compétition, prédation, maladie, reproduction, migration, événements, factions et activité du joueur.

La prédation n’est qu’une pression parmi plusieurs. Une pression n’impose pas une réaction fixe. Une pénurie peut réduire la reproduction, augmenter la mortalité, provoquer une migration ou produire une autre réponse compatible avec l’espèce et le contexte.

Les populations peuvent osciller et connaître des déséquilibres temporaires. Le système ne recherche pas artificiellement un équilibre parfait.

### Pressions, intentions et actions

Pour éviter une logique remplie de conditions spécialisées, privilégier à terme un modèle conceptuel du type :

```text
État du monde
→ Pressions
→ Intentions
→ Actions possibles
→ Évaluation
→ Action
→ Conséquence
```

Cette logique pourra éventuellement être partagée par des groupes de créatures, populations et factions. Ne pas imposer cette abstraction à une mécanique simple si elle n’apporte aucune valeur concrète.

### Déplacements motivés

Une migration ou un déplacement important doit avoir une raison identifiable : nourriture insuffisante, territoire, habitat, menace, guerre, fuite, ordre de faction, exploration ou opportunité.

La destination doit être accessible et suffisamment compatible. Éviter les déplacements arbitraires uniquement destinés à produire de l’activité.

### Capacité dynamique des zones

Préférer la question :

> Combien d’individus cette zone peut-elle naturellement supporter ?

à une règle comme :

> Faire apparaître cinq créatures toutes les dix minutes.

La capacité d’une zone peut évoluer selon les ressources, l’état de l’habitat, le climat, les autres populations et les événements. Les populations doivent évoluer autour de conditions dynamiques plutôt que de respawns artificiels visibles.

### Abstraction et robustesse

L’écologie doit produire des résultats crédibles, compréhensibles et amusants, pas simuler scientifiquement chaque individu.

Privilégier les agrégats et les pressions plutôt que des interactions physiques inutiles hors écran. Une petite action du joueur ne doit normalement pas provoquer un effet domino détruisant l’ensemble de l’écosystème ou de l’économie.

## Résilience et extinction

La simulation doit permettre reproduction, récupération, migration, refuges et recolonisation sans garantir la survie d’une espèce.

- Une extinction locale peut être suivie d’une recolonisation.
- Une extinction régionale exige l’absence de population viable et de source réaliste de retour.
- Une extinction mondiale doit rester rare et résulter d’une pression importante et durable.
- Quelques groupes ou camps détruits ne suffisent normalement pas à exterminer une espèce.

Une extinction significative doit avoir une chaîne causale explicable, pas résulter d’un simple accident de simulation abstraite.

## Factions, information et histoire

Les factions pourront agir selon les informations et ressources qu’elles possèdent réellement. Elles ne doivent pas être omniscientes. Leurs actions peuvent coûter de l’or, de la nourriture, des soldats, de l’influence, du temps ou d’autres ressources pertinentes.

Une faction ne peut pas financer une action sans ressources ni réagir à une menace qu’elle ne peut raisonnablement connaître. Ne pas développer une IA macro complète avant que les fondations plus simples soient prêtes.

L’information peut se propager progressivement :

```text
Événement
→ témoin
→ rumeur
→ voyageur
→ village
→ autorité
```

Une information peut conserver sa source, sa distance, son délai et sa fiabilité. Les changements importants doivent être compréhensibles grâce aux dialogues, traces, indices visuels ou outils de debug.

Une zone peut conserver une mémoire historique minimale : ancien occupant, bataille récente, destruction d’un camp, mort d’un être unique, changement de faction ou catastrophe. Conserver uniquement ce qui apporte une valeur réelle au gameplay, à la cohérence ou à la narration.

## Rendu représentant l’état

Le rendu doit représenter l’état du monde sans en être l’unique source de vérité.

Un village humain et un village hors-la-loi peuvent partager une base physique tout en présentant des drapeaux, gardes, marchands, barricades et décorations différents. Le changement visuel reflète l’occupation enregistrée par la simulation.

## Principes de qualité

Le futur système doit favoriser :

- la causalité : expliquer les changements importants ;
- l’inertie : éviter les oscillations artificiellement rapides ;
- la résilience : permettre la récupération sans imposer le retour à l’état initial ;
- l’observabilité : expliquer en debug états et décisions ;
- la performance : abstraire ce qui est éloigné ;
- la modularité : limiter l’impact de l’ajout ou du retrait d’un système.

## Outils futurs de simulation

Lorsque la première simulation systémique sera réellement développée, prévoir progressivement des outils adaptés :

- **contrôle du temps** : pause, vitesse normale, accélérations et avance par tick ;
- **inspecteur du monde** : état d’une zone, tags, populations, ressources, occupation, menaces et migrations ;
- **journal des événements** : changements significatifs et leurs causes ;
- **statistiques** : populations, morts, naissances, migrations, ressources, occupations et factions ;
- **scénarios reproductibles** : état initial, durée, règles, conditions de réussite et d’échec ;
- **simulation sans rendu** : tester autant que possible la logique sans charger la présentation complète.

Ces outils sont des objectifs futurs. Ne pas les implémenter avant le début validé du premier prototype systémique.

## Tests futurs

Lorsque les systèmes concernés existeront, tester leur comportement réel et pas seulement l’absence d’erreur. Exemples de règles :

- une créature respecte ses préférences environnementales ;
- une migration possède une cause ;
- une population ne croît pas sans limite et peut récupérer ;
- une extinction locale reste possible ;
- une faction ne finance pas une action sans ressources ;
- un petit événement ne produit pas automatiquement une quête ;
- une zone peut rester vide ;
- une nouvelle créature respecte ses contraintes d’habitat.

## Premier vertical slice systémique

Après consolidation de la démo, commencer par un monde abstrait minuscule plutôt que par une grande carte complète.

Exemple :

```text
Forest_A
Forest_B
Village_A
Camp_A
```

Avec seulement quelques populations ou groupes. Une première chaîne causale testable pourrait être :

```text
Forest_A contient des cerfs et une petite meute de loups
→ le temps avance
→ la pression alimentaire augmente
→ une partie de la meute évalue les zones voisines
→ elle migre vers Forest_B
→ le journal explique la cause et le résultat
```

Ajouter de la complexité uniquement lorsque cette boucle est compréhensible, reproductible et stable.

## Seuil avant implémentation

Le Monde Vivant ne commence pas automatiquement après la rédaction de ce document. Il faut auparavant :

- une boucle jouable suffisamment consolidée ;
- une architecture réelle auditée ;
- un premier scénario systémique volontairement petit ;
- des données et résultats observables ;
- une stratégie minimale de sauvegarde et de versionnement ;
- une validation explicite de l’utilisateur.

Le premier prototype devra tester une seule chaîne causale limitée plutôt qu’un monde complet.
