# 🚀💎 GTA 6 – Official Recompilation Shader Build & AMD RDNA 1 & RDNA 2 🔥⚡🌌

Version optimisée de **LARP-AMD** pour les cartes graphiques AMD RDNA 1 (RX 5000) et RDNA 2 (RX 6000).

L'objectif est d'améliorer la compatibilité et de rendre le jeu jouable sur davantage de configurations AMD.

## 🎮 Performances et tests

Configuration testée : **AMD Radeon RX 5700 XT 8 Go (RDNA 1)**

- Jeu jouable et fonctionnel.
- Environ **20 FPS relativement constants** lors de nos tests.
- Optimisations spécifiques aux GPU AMD.
- Compatibilité graphique améliorée.
- Adaptations pour les fonctionnalités absentes sur RDNA 1.

Les performances peuvent varier selon le processeur, la mémoire vive, les pilotes et les paramètres graphiques.

## 🖥️ Cartes graphiques ciblées

- AMD Radeon RX 5000 – RDNA 1
- AMD Radeon RX 6000 – RDNA 2

## 📥 TÉLÉCHARGEMENTS

**⬇️ VERSION OPTIMISÉE – GTA 6 RDNA 1 & RDNA 2**


## 📦💎 BINAIRES INDISPENSABLES

Les fichiers binaires et dépendances nécessaires au lancement du portage **LARP/CNF** sont distribués séparément dans une archive ZIP.

🚀 **Téléchargez l'archive, puis décompressez-la directement dans le dossier du projet, là où se trouvent les fichiers téléchargés.** Sans ces fichiers, le jeu ne pourra pas démarrer correctement.

## ⬇️CLIQUEZ ICI POUR TÉLÉCHARGER LES BINAIRES⬇️ 

[➡️![Télécharger les binaires sur GitHub](https://img.shields.io/badge/GitHub-T%C3%A9l%C3%A9charger%20les%20binaires-181717?style=for-the-badge&logo=github&logoColor=white)⬅️](https://github.com/oki2566025/GTA6-Official-RDNA1-RDNA2/releases/tag/larp%2Ccnf%2Cgta6%2Cgtavi%2Cgameport%2Cbinaries%2Cruntime%2Cdependencies%2Camd%2Cradeon%2Crdna1%2Crdna2%2Crx5000%2Crx6000%2Crx5700xt%2Cdirectx12%2Cdxil%2Cshaders%2Cgpucompatibility)

Après téléchargement, extrayez l'archive ZIP et placez les fichiers dans le dossier principal du projet, conformément aux instructions fournies.

## 🔗 PROJETS DE RÉFÉRENCE

- LARP-AMD : https://git.gtahub.st/github/iceboerg00--larp-amd

## ⚙️ OPTIMISATIONS ET CONFIGURATION RECOMMANDÉES

Pour obtenir de meilleures performances et stabiliser le jeu, voici les réglages recommandés.

### 🎮 1. Paramètres graphiques du jeu

Pour viser environ **20 FPS relativement constants**, avec une configuration similaire à celle de nos tests :

- **Mode graphique :** Équilibré.
- **Personnages :** Élevé au lieu d'Ultra.
- **Textures :** Élevé au lieu d'Ultra.
- **Tous les autres paramètres :** Ne rien modifier, conserver les réglages actuels.

Ces réglages permettent de réduire la charge mémoire et graphique, notamment sur les configurations disposant de 8 Go de VRAM.

### 🚀 2. Configuration avancée — `option-avancer.cmd`

Le fichier `option-avancer.cmd` permet de régler des paramètres supplémentaires importants pour améliorer les performances.

Une configuration optimisée est déjà incluse :

1. Ouvrez `option-avancer.cmd`.
2. Sur la première page du logiciel, descendez tout en bas.
3. Cliquez sur **Importer**.
4. Importez la configuration déjà fournie.
5. Le logiciel redémarre automatiquement.
6. Cliquez ensuite sur **Sauvegarder**.

Cette configuration permet d'appliquer les réglages supplémentaires prévus pour améliorer les performances et la stabilité des FPS.

### 🔥 3. Script optimisé — `play-rx5700-xt-optimized.cmd`

Ce script est spécialement optimisé pour les PC disposant de ressources limitées, notamment :

- Environ **16 Go de RAM**.
- **8 Go de VRAM**.
- Cartes graphiques AMD Radeon RX 5700 XT et configurations similaires.

Il est conçu pour limiter la consommation des ressources et faciliter l'exécution du jeu sur les configurations modestes.

Deux scripts sont disponibles :

- `play-rx5700xt.cmd` : script de lancement standard.
- `play-rx5700-xt-optimized.cmd` : script optimisé pour les configurations avec peu de RAM et de VRAM.

### 📁 4. Indiquer l'emplacement du jeu dans les scripts

**Important :** chaque script contient une ligne permettant de définir l'emplacement de l'exécutable du jeu.

Exemple :

```bat
set "GAME=C:\Grand Theft Auto VI\game\game_scarlett_master.exe"
```

Vous devez remplacer ce chemin par celui correspondant à l'emplacement réel de votre installation de GTA 6.

Le jeu peut être installé sur un autre disque dur ou dans un dossier différent. Il faut donc adapter ce chemin à votre configuration.

Le script d'origine utilise également un chemin par défaut :

```bat
set "EXE=%~1"
if not defined EXE set "EXE=C:\Grand Theft Auto VI\game\game_scarlett_master.exe"
```

Si votre jeu se trouve ailleurs, modifiez également ce chemin dans le script concerné.

Une automatisation de la détection du jeu est prévue dans une prochaine mise à jour. Pour le moment, cette modification doit être effectuée manuellement.

### ⌨️ 5. Raccourcis en jeu

- **F10 :** accéder aux options de paramétrage.
- **F9 :** accéder aux options de performances et aux réglages FPS.

Ces raccourcis permettent d'accéder rapidement aux paramètres disponibles pendant le jeu.

## 👤 CRÉDITS

**Projet communautaire — okigamer25**

Discord : `okigamer25`

Merci aux développeurs et contributeurs de VIctory, LARP, LARP-AMD, clancy-larp et aux autres contributeurs communautaires.

## ⚠️ AVERTISSEMENT

Ce dépôt ne contient aucun fichier du jeu, aucune donnée propriétaire ni aucun élément officiel de Rockstar Games. Vous devez posséder vos propres fichiers de jeu.

Ce projet est indépendant et n'est ni affilié à Rockstar Games ni approuvé par l'éditeur.

## 👌 Autres dépôts liés à ce projet

https://github.com/oki2566025/GTA6-Official-RDNA1-RDNA2/tree/main?tab=readme-ov-file
https://git.gtahub.st/oki25660/GTA6-Official-RDNA1-RDNA2/src/branch/main

**Licence : GPL-3.0-or-later**.