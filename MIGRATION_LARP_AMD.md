# Migration de LARP vers LARP-AMD

> **Objet :** retracer la filiation entre le projet LARP et son fork
> `larp-amd`, identifier les bases de code réellement citées dans les
> publications et documenter la méthode de migration des changements.
>
> **État de la documentation :** 10 décembre 2026. Les liens GitHub
> restent consultables ; les branches, tags et publications peuvent
> évoluer.

## 1. Résumé

`iceboerg00/larp-amd` est bien déclaré par GitHub comme un **fork direct
de `larpcity/larp`**. Ce lien n'est donc pas une simple ressemblance de
nom : la page du dépôt affiche explicitement « forked from larpcity/larp
».
Maintenance et migration de LARP-AMD
Projet principal :
iceboerg00/larp-amd

Objectif : maintenir LARP-AMD à jour en important, de façon
contrôlée, les améliorations utiles provenant des projets LARP dont il
est issu ou qu'il utilise comme références.

État de la documentation : 10 décembre 2026. Les branches, tags et
publications peuvent évoluer.

1. Le projet que nous maintenons : LARP-AMD
Le dépôt iceboerg00/larp-amd
est notre point de départ et notre cible pour les prochaines mises à
jour. GitHub le présente comme un fork de
larpcity/larp.

LARP-AMD adapte le code de LARP pour améliorer sa compatibilité avec les
cartes graphiques AMD Radeon, tout en conservant la prise en charge
d'autres GPU. Les notes de publication montrent que le mainteneur a
intégré des correctifs provenant d'autres versions de LARP, puis les a
combinés avec ses propres adaptations.

Règle de maintenance : chaque nouvelle migration doit préserver
l'état fonctionnel de LARP-AMD. On part de sa dernière version, on
identifie les améliorations upstream pertinentes, puis on les importe et
on les teste. On ne remplace pas simplement le fork par le dernier code
du projet parent.
Notre point de départ
- Dépôt à maintenir :
  iceboerg00/larp-amd
- Dernières releases : Releases
  LARP-AMD
- Branche principale : Code
  source
- Historique : Commits
  LARP-AMD
- Journal des changements :
  CHANGELOG
2. Carte des relations entre dépôts
```mermaid
flowchart TD
    AMD["iceboerg00/larp-amd<br/>PROJET PRINCIPAL À MAINTENIR"]
    L["larpcity/larp<br/>parent GitHub déclaré"]
    G["gamingwithhomie/larp<br/>source de versions et correctifs citée"]
    V["VIctory<br/>crédit historique du projet"]
    L -->|"filiation GitHub"| AMD
    G -.->|"correctifs et bases repris selon les releases"| AMD
    V -.->|"origine historique mentionnée par LARP"| L
    AMD -->|"base conservée pour chaque mise à jour"| NEXT["Prochaine version LARP-AMD"]
```
Dépôts et pages de référence
  Élément                  Rôle            Lien
  larpcity/larp          Dépôt GitHub    Ouvrir le dépôt
parent déclaré
du fork         

  Développement LARP       Serveur vers    git.larpcity.xyz/larpcity/larp
actuel                   lequel le
projet LarpCity
indique avoir
déplacé son
développement   

  gamingwithhomie/larp   Dépôt           Ouvrir le dépôt
explicitement
cité dans les
notes de
versions AMD
comme base et
source de
correctifs      

  iceboerg00/larp-amd    Fork adapté et  Ouvrir le dépôt
maintenu
séparément      
VIctory                Projet crédité  Ouvrir le dépôt
comme base
historique
À noter : la page GitHub larpcity/larp précise qu'elle est
désormais un miroir en lecture seule et que le développement LarpCity a
déménagé. Pour suivre le projet parent aujourd'hui, il faut donc
consulter le serveur Git indiqué dans la page du miroir, et pas
seulement surveiller les commits du miroir GitHub.
3. Ce que la migration AMD a réellement changé
Le README de larp-amd présente le fork comme une version de LARP qui
fonctionne mieux sur les GPU AMD Radeon. Les notes de publication
permettent de voir des exemples concrets de ce travail.
Correctifs AMD documentés
- Gestion du descriptor heap : la première publication AMD
  explique un problème de taille et d'indices de descripteurs pouvant
  provoquer une image noire sur AMD.
- Traduction des shaders : des adaptations ont été ajoutées pour
  contourner certains problèmes du compilateur de shaders AMD.
- RX 6000 / RDNA 2 : plusieurs versions ont ciblé des plantages «
  device removed ».
- RX 7000 et RX 9000 : des corrections et réglages ont été ajoutés
  au fil des versions.
- Frame Generation : le fork a fait évoluer la prise en charge de
  FSR et a ajouté une option Intel XeSS.
- Stabilité et mémoire : plusieurs publications mentionnent des
  corrections de synchronisation, de mémoire GPU, de pipelines et de
  plantages.
Il s'agit d'exemples attestés dans les notes de version, et non d'une
liste exhaustive de tous les changements du code.
4. Historique de migration et bases de code identifiées
Les informations ci-dessous viennent des notes des releases et de
l'historique des commits du fork.
  Étape                Base ou relation indiquée Événement
  AMD Fix initial      gamingwithhomie/larp,   Première base AMD
commit 1c2a608, avec    explicitement documentée
des changements jusqu'à   ; correctif du
d5656ef3                descriptor heap et
réglage de largeur de
wave.

  AMD 3                Continuité de la base AMD Ajout du diagnostic des
précédente                plantages GPU et
poursuite des correctifs
AMD.

  AMD 4                gamingwithhomie/larp    Tentative d'intégration
v1.1.0                    de cette version
upstream et de nouvelles
fonctions.

  AMD 4.1              Suite de AMD 4            Correctifs de
régression, mais
publication retirée.

  AMD 4.2              Retour à la base AMD 3    Retour à une base connue
comme fonctionnelle,
ajout du correctif RX
6000 et du launcher.

  AMD 4.3 test         Basée sur AMD 4.2         Série de tests ciblant
les plantages RX 6000.

  AMD 4.5              Correctifs de             Intégration progressive
gamingwithhomie/larp    de correctifs de
v1.1.9 à v1.1.11          performance, stabilité,
FSR, XeSS et Anti-Lag 2.

  AMD 4.5.1            Suite de AMD 4.5          Correctifs
supplémentaires pour RX
6000, RX 9070 XT, eau et
ombres.

  AMD 4.6              Nouvelle intégration      Les notes annoncent
upstream                  notamment des correctifs
issus de
gamingwithhomie/larp
v1.1.12 et des
améliorations RX 9000.
AMD 4.6.1            Suite de AMD 4.6          Correctifs
supplémentaires ; le
journal des commits
indique un commit de
fusion intitulé « Merge
amd-4.6.1 ».
Pourquoi le retour à AMD 4.2 est important
Les notes de AMD 4 et 4.1 indiquent que l'intégration de la version
upstream v1.1.0 a entraîné des régressions chez certains utilisateurs :
affichage incorrect des personnages et problèmes de démarrage.

La version AMD 4.2 annonce explicitement un retour à la base AMD 3, avec
réintégration de certains correctifs de manière contrôlée.

C'est un exemple concret de migration sélective : le développeur ne
conserve pas nécessairement une fusion complète si celle-ci casse des
fonctions déjà corrigées. Il revient à une base stable, puis peut
reprendre les changements un par un.
5. Liens directs pour vérifier les étapes
Dépôt AMD
- Code source de larp-amd
- README de
  larp-amd
- CHANGELOG du
  fork
- Historique des
  commits
- Branches
- Tags
- Toutes les
  releases
- Issues
- Pull requests
Projet parent et comparaison
- Dépôt GitHub parent
  larpcity/larp
- Historique du miroir
  GitHub
- Développement LarpCity
  déplacé
- Page GitHub des forks du dépôt
  parent
- Comparaison des branches main sur
  GitHub
La comparaison GitHub ci-dessus est un point d'entrée pratique. Comme
le dépôt parent est un miroir et que les branches peuvent diverger,
une comparaison de commits n'est exploitable que si les deux
références existent et partagent une base Git commune.

Dépôt intermédiaire cité dans les releases
- Code source
  gamingwithhomie/larp
- Historique de ses
  commits
- Tags et versions
6. Comment lire correctement la relation de migration
Le fork GitHub conserve une relation de parenté Git avec
larpcity/larp, mais les notes de versions montrent que le développeur
a aussi travaillé à partir de gamingwithhomie/larp et a repris
certains de ses changements.

La bonne représentation n'est donc pas « LARP publie une version, AMD la
copie automatiquement ». C'est plutôt :
1. Le développeur identifie une version ou un correctif upstream utile.
2. Il vérifie la base de code sur laquelle ce changement a été
   développé.
3. Il sélectionne les commits ou correctifs pertinents.
4. Il les intègre dans la branche AMD, parfois en les adaptant.
5. Il teste les changements sur les cartes concernées.
6. Il publie une nouvelle release AMD si les tests sont satisfaisants.
Une mise à jour upstream peut donc être intégrée en totalité,
partiellement, ou reportée si elle provoque une régression.
7. Flux de travail : mettre à jour LARP-AMD
Le dépôt cible reste toujours
iceboerg00/larp-amd. Les
autres dépôts servent de références pour trouver des changements à
importer.
1. Partir de la dernière release LARP-AMD et relever son tag ainsi
   que son commit exact.
2. Consulter les sources upstream : le dépôt parent LARP et le
   dépôt gamingwithhomie/larp, en vérifiant les branches et commits
   réellement actifs.
3. Comparer les changements depuis les bases déjà intégrées dans
   LARP-AMD.
4. Sélectionner les correctifs utiles et vérifier qu'ils ne
   suppriment pas les adaptations AMD.
5. Intégrer les changements dans une branche de travail LARP-AMD,
   sans remplacer directement la branche stable.
6. Tester les fonctions concernées, en particulier les shaders, la
   mémoire GPU, les descripteurs, les pipelines et la génération
   d'images.
7. Publier une nouvelle release LARP-AMD avec une note qui indique
   les commits sources, les adaptations conservées et les tests
   effectués.
Le résultat attendu est une nouvelle version du fork AMD, pas une
nouvelle copie du projet upstream.
8. Règles de contrôle des migrations
Pour maintenir larp-amd à jour sans perdre les adaptations AMD :
- Identifier la base de référence : noter le dépôt, la branche, le
  tag et le commit exacts utilisés.
- Comparer les historiques : repérer les commits upstream absents
  du fork.
- Classer les changements : séparer les corrections générales, les
  modifications spécifiques à AMD et les changements qui touchent les
  deux.
- Intégrer progressivement : privilégier des lots de commits
  cohérents plutôt qu'une fusion globale non vérifiée.
- Résoudre les conflits : contrôler particulièrement les shaders,
  la gestion mémoire GPU, les descripteurs, les pipelines et la frame
  generation.
- Tester les générations AMD : valider séparément les RX 6000, RX
  7000 et RX 9000 lorsque le correctif les concerne.
- Documenter chaque release : indiquer le commit upstream
  d'origine, les commits repris, les adaptations locales et les
  régressions éventuelles.
Informations à consigner pour chaque migration
  Champ                      Exemple de valeur à renseigner
  Dépôt source               gamingwithhomie/larp
Branche source             main ou branche réellement utilisée
Tag source                 Version upstream concernée
Commit source              SHA complet
Dépôt cible                iceboerg00/larp-amd
Branche cible              main ou branche de travail
Correctifs AMD conservés   Liste des commits / fichiers
Tests effectués            GPU, pilote, scénario, résultat
Release produite           Tag AMD et date
9. Conclusion
iceboerg00/larp-amd est le projet à conserver et à faire évoluer. Sa
relation de fork avec larpcity/larp établit sa filiation GitHub,
tandis que les releases montrent des apports issus de
gamingwithhomie/larp et des adaptations propres à AMD.

Pour les prochaines versions, la priorité est donc de faire progresser
LARP-AMD sans perdre ses correctifs matériels. Les numéros de version ne
suffisent pas : il faut suivre les commits, les bases réellement
utilisées, les changements importés et les tests réalisés.
Sources principales
1. Page du fork
   iceboerg00/larp-amd ---
   relation de fork, description du projet, README et crédits.
2. Releases de
   larp-amd ---
   bases de versions, changements AMD et historique des publications.
3. Historique des commits de
   larp-amd
   --- commits de migration et intégrations.
4. Page de larpcity/larp ---
   mention du miroir en lecture seule et du déplacement du
   développement.
5. Dépôt
   gamingwithhomie/larp ---
   base intermédiaire citée par les notes de versions AMD.
Le projet `larp-amd` adapte LARP pour mieux fonctionner sur les cartes
AMD Radeon, notamment les générations RX 6000, RX 7000 et RX 9000. Son
README précise aussi qu'il fonctionne avec des cartes NVIDIA et Intel :
« AMD » décrit sa priorité de compatibilité, pas une exclusivité
matérielle.

Il faut toutefois distinguer trois niveaux de filiation :

1.  **Filiation GitHub :** `larp-amd` est un fork déclaré de
    `larpcity/larp`.
2.  **Base technique utilisée :** les notes de version AMD citent aussi
    `gamingwithhomie/larp` comme base de code et comme source de
    changements repris.
3.  **Origine plus ancienne :** le README de `larp-amd` crédite
    également le projet `VIctory` comme base historique de LARP.

Ces relations sont complémentaires. Elles ne signifient pas que chaque
version de `larp-amd` est une fusion intégrale et automatique de la
dernière version de chacun de ces dépôts.

## 2. Carte des relations entre dépôts

``` mermaid
flowchart TD
    LC["larpcity/larp<br/>parent GitHub déclaré"]
    GH["gamingwithhomie/larp<br/>base technique citée dans les releases"]
    AMD["iceboerg00/larp-amd<br/>fork adapté et maintenu séparément"]
    V["VIctory<br/>base historique créditée par LARP"]
    LC -->|"relation de fork GitHub"| AMD
    GH -.->|"base et correctifs repris selon les releases"| AMD
    V -.->|"crédit historique dans le README LARP"| LC
```

### Dépôts et pages de référence

  -------------------------------------------------------------------------------------------------------------------
  Élément                  Rôle            Lien
  ------------------------ --------------- --------------------------------------------------------------------------
  `larpcity/larp`          Dépôt GitHub    [Ouvrir le dépôt](https://github.com/larpcity/larp)
                           parent déclaré  
                           du fork         

  Développement LARP       Serveur vers    [git.larpcity.xyz/larpcity/larp](https://git.larpcity.xyz/larpcity/larp)
  actuel                   lequel le       
                           projet LarpCity 
                           indique avoir   
                           déplacé son     
                           développement   

  `gamingwithhomie/larp`   Dépôt           [Ouvrir le dépôt](https://github.com/gamingwithhomie/larp)
                           explicitement   
                           cité dans les   
                           notes de        
                           versions AMD    
                           comme base et   
                           source de       
                           correctifs      

  `iceboerg00/larp-amd`    Fork adapté et  [Ouvrir le dépôt](https://github.com/iceboerg00/larp-amd)
                           maintenu        
                           séparément      

  `VIctory`                Projet crédité  [Ouvrir le dépôt](https://github.com/Marvisak/VIctory)
                           comme base      
                           historique      
  -------------------------------------------------------------------------------------------------------------------

**À noter :** la page GitHub `larpcity/larp` précise qu'elle est
désormais un miroir en lecture seule et que le développement LarpCity a
déménagé. Pour suivre le projet parent aujourd'hui, il faut donc
consulter le serveur Git indiqué dans la page du miroir, et pas
seulement surveiller les commits du miroir GitHub.

## 3. Ce que la migration AMD a réellement changé

Le README de `larp-amd` présente le fork comme une version de LARP qui
fonctionne mieux sur les GPU AMD Radeon. Les notes de publication
permettent de voir des exemples concrets de ce travail.

### Correctifs AMD documentés

-   **Gestion du descriptor heap :** la première publication AMD
    explique un problème de taille et d'indices de descripteurs pouvant
    provoquer une image noire sur AMD.
-   **Traduction des shaders :** des adaptations ont été ajoutées pour
    contourner certains problèmes du compilateur de shaders AMD.
-   **RX 6000 / RDNA 2 :** plusieurs versions ont ciblé des plantages «
    device removed ».
-   **RX 7000 et RX 9000 :** des corrections et réglages ont été ajoutés
    au fil des versions.
-   **Frame Generation :** le fork a fait évoluer la prise en charge de
    FSR et a ajouté une option Intel XeSS.
-   **Stabilité et mémoire :** plusieurs publications mentionnent des
    corrections de synchronisation, de mémoire GPU, de pipelines et de
    plantages.

Il s'agit d'exemples attestés dans les notes de version, et non d'une
liste exhaustive de tous les changements du code.

## 4. Historique de migration et bases de code identifiées

Les informations ci-dessous viennent des notes des releases et de
l'historique des commits du fork.

  ------------------------------------------------------------------------
  Étape                 Base ou relation indiquée Événement
  --------------------- ------------------------- ------------------------
  AMD Fix initial       `gamingwithhomie/larp`,   Première base AMD
                        commit `1c2a608`, avec    explicitement documentée
                        des changements jusqu'à   ; correctif du
                        `d5656ef3`                descriptor heap et
                                                  réglage de largeur de
                                                  wave.

  AMD 3                 Continuité de la base AMD Ajout du diagnostic des
                        précédente                plantages GPU et
                                                  poursuite des correctifs
                                                  AMD.

  AMD 4                 `gamingwithhomie/larp`    Tentative d'intégration
                        v1.1.0                    de cette version
                                                  upstream et de nouvelles
                                                  fonctions.

  AMD 4.1               Suite de AMD 4            Correctifs de
                                                  régression, mais
                                                  publication retirée.

  AMD 4.2               Retour à la base AMD 3    Retour à une base connue
                                                  comme fonctionnelle,
                                                  ajout du correctif RX
                                                  6000 et du launcher.

  AMD 4.3 test          Basée sur AMD 4.2         Série de tests ciblant
                                                  les plantages RX 6000.

  AMD 4.5               Correctifs de             Intégration progressive
                        `gamingwithhomie/larp`    de correctifs de
                        v1.1.9 à v1.1.11          performance, stabilité,
                                                  FSR, XeSS et Anti-Lag 2.

  AMD 4.5.1             Suite de AMD 4.5          Correctifs
                                                  supplémentaires pour RX
                                                  6000, RX 9070 XT, eau et
                                                  ombres.

  AMD 4.6               Nouvelle intégration      Les notes annoncent
                        upstream                  notamment des correctifs
                                                  issus de
                                                  `gamingwithhomie/larp`
                                                  v1.1.12 et des
                                                  améliorations RX 9000.

  AMD 4.6.1             Suite de AMD 4.6          Correctifs
                                                  supplémentaires ; le
                                                  journal des commits
                                                  indique un commit de
                                                  fusion intitulé « Merge
                                                  amd-4.6.1 ».
  ------------------------------------------------------------------------

### Pourquoi le retour à AMD 4.2 est important

Les notes de AMD 4 et 4.1 indiquent que l'intégration de la version
upstream v1.1.0 a entraîné des régressions chez certains utilisateurs :
affichage incorrect des personnages et problèmes de démarrage.

La version AMD 4.2 annonce explicitement un retour à la base AMD 3, avec
réintégration de certains correctifs de manière contrôlée.

C'est un exemple concret de migration sélective : le développeur ne
conserve pas nécessairement une fusion complète si celle-ci casse des
fonctions déjà corrigées. Il revient à une base stable, puis peut
reprendre les changements un par un.

## 5. Liens directs pour vérifier les étapes

### Dépôt AMD

-   [Code source de `larp-amd`](https://github.com/iceboerg00/larp-amd)
-   [README de
    `larp-amd`](https://github.com/iceboerg00/larp-amd/blob/main/README.md)
-   [CHANGELOG du
    fork](https://github.com/iceboerg00/larp-amd/blob/main/CHANGELOG.md)
-   [Historique des
    commits](https://github.com/iceboerg00/larp-amd/commits/main/)
-   [Branches](https://github.com/iceboerg00/larp-amd/branches)
-   [Tags](https://github.com/iceboerg00/larp-amd/tags)
-   [Toutes les
    releases](https://github.com/iceboerg00/larp-amd/releases)
-   [Issues](https://github.com/iceboerg00/larp-amd/issues)
-   [Pull requests](https://github.com/iceboerg00/larp-amd/pulls)

### Projet parent et comparaison

-   [Dépôt GitHub parent
    `larpcity/larp`](https://github.com/larpcity/larp)
-   [Historique du miroir
    GitHub](https://github.com/larpcity/larp/commits/main/)
-   [Développement LarpCity
    déplacé](https://git.larpcity.xyz/larpcity/larp)
-   [Page GitHub des forks du dépôt
    parent](https://github.com/larpcity/larp/forks)
-   [Comparaison des branches `main` sur
    GitHub](https://github.com/larpcity/larp/compare/main...iceboerg00:larp-amd:main)

> La comparaison GitHub ci-dessus est un point d'entrée pratique. Comme
> le dépôt parent est un miroir et que les branches peuvent diverger,
> une comparaison de commits n'est exploitable que si les deux
> références existent et partagent une base Git commune.

### Dépôt intermédiaire cité dans les releases

-   [Code source
    `gamingwithhomie/larp`](https://github.com/gamingwithhomie/larp)
-   [Historique de ses
    commits](https://github.com/gamingwithhomie/larp/commits/main/)
-   [Tags et versions](https://github.com/gamingwithhomie/larp/tags)

## 6. Comment lire correctement la relation de migration

Le fork GitHub conserve une relation de parenté Git avec
`larpcity/larp`, mais les notes de versions montrent que le développeur
a aussi travaillé à partir de `gamingwithhomie/larp` et a repris
certains de ses changements.

La bonne représentation n'est donc pas « LARP publie une version, AMD la
copie automatiquement ». C'est plutôt :

1.  Le développeur identifie une version ou un correctif upstream utile.
2.  Il vérifie la base de code sur laquelle ce changement a été
    développé.
3.  Il sélectionne les commits ou correctifs pertinents.
4.  Il les intègre dans la branche AMD, parfois en les adaptant.
5.  Il teste les changements sur les cartes concernées.
6.  Il publie une nouvelle release AMD si les tests sont satisfaisants.

Une mise à jour upstream peut donc être intégrée en totalité,
partiellement, ou reportée si elle provoque une régression.

## 7. Méthode recommandée pour les prochaines migrations

Pour maintenir `larp-amd` à jour sans perdre les adaptations AMD :

-   **Identifier la base de référence :** noter le dépôt, la branche, le
    tag et le commit exacts utilisés.
-   **Comparer les historiques :** repérer les commits upstream absents
    du fork.
-   **Classer les changements :** séparer les corrections générales, les
    modifications spécifiques à AMD et les changements qui touchent les
    deux.
-   **Intégrer progressivement :** privilégier des lots de commits
    cohérents plutôt qu'une fusion globale non vérifiée.
-   **Résoudre les conflits :** contrôler particulièrement les shaders,
    la gestion mémoire GPU, les descripteurs, les pipelines et la frame
    generation.
-   **Tester les générations AMD :** valider séparément les RX 6000, RX
    7000 et RX 9000 lorsque le correctif les concerne.
-   **Documenter chaque release :** indiquer le commit upstream
    d'origine, les commits repris, les adaptations locales et les
    régressions éventuelles.

### Informations à consigner pour chaque migration

  Champ                      Exemple de valeur à renseigner
  -------------------------- ---------------------------------------
  Dépôt source               `gamingwithhomie/larp`
  Branche source             `main` ou branche réellement utilisée
  Tag source                 Version upstream concernée
  Commit source              SHA complet
  Dépôt cible                `iceboerg00/larp-amd`
  Branche cible              `main` ou branche de travail
  Correctifs AMD conservés   Liste des commits / fichiers
  Tests effectués            GPU, pilote, scénario, résultat
  Release produite           Tag AMD et date

## 8. Conclusion

`larp-amd` est un fork déclaré de `larpcity/larp`, mais son évolution ne
se résume pas à suivre mécaniquement le dépôt parent. Les notes de
publication montrent une migration technique sélective, avec une base
explicitement issue de `gamingwithhomie/larp`, des adaptations AMD
propres au fork et des intégrations upstream progressives.

Le point essentiel pour la suite est de suivre les commits et non
seulement les numéros de version. Deux projets peuvent avoir des
versions numérotées différemment, intégrer les mêmes correctifs à des
moments différents ou conserver des modifications locales incompatibles
avec une fusion automatique.

------------------------------------------------------------------------

## Sources principales

1.  [Page du fork
    `iceboerg00/larp-amd`](https://github.com/iceboerg00/larp-amd) ---
    relation de fork, description du projet, README et crédits.
2.  [Releases de
    `larp-amd`](https://github.com/iceboerg00/larp-amd/releases) ---
    bases de versions, changements AMD et historique des publications.
3.  [Historique des commits de
    `larp-amd`](https://github.com/iceboerg00/larp-amd/commits/main/)
    --- commits de migration et intégrations.
4.  [Page de `larpcity/larp`](https://github.com/larpcity/larp) ---
    mention du miroir en lecture seule et du déplacement du
    développement.
5.  [Dépôt
    `gamingwithhomie/larp`](https://github.com/gamingwithhomie/larp) ---
    base intermédiaire citée par les notes de versions AMD.
