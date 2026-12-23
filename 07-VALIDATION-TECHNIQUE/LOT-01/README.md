# LOT 1 — Validation technique des méthodes statistiques

**Statut :** protocole de tests et exemples pédagogiques ; non adopté institutionnellement.  
**Périmètre :** plan de sondage, probabilités d'inclusion, poids de base, non-réponse, estimation pondérée, variance et confidentialité de diffusion.  
**Version :** 1.0 — 23 décembre 2026.

## 1. Objectif

Transformer les recommandations des chapitres 5, 8, 9 et 10 en scénarios de tests reproductibles. Les données et résultats de ce lot sont entièrement synthétiques. Ils ne constituent ni une enquête réelle ni un calibrage national.

## 2. Fichiers

- `donnees_synthetiques.csv` : 24 ménages fictifs répartis dans deux strates et huit grappes.
- `tests_R.R` : contrôles de structure, probabilités, poids, total et moyenne pondérés, et estimation de variance avec le package `survey`.
- `tests_STATA.do` : contrôles équivalents et déclaration du plan complexe dans Stata.
- `cahier-tests.md` : cas de tests, résultats attendus et règles de décision.
- `grille-confidentialite.md` : contrôle des produits statistiques avant diffusion.

## 3. Exécution

### R

Installer une fois le package requis :

```r
install.packages("survey")
```

Depuis ce dossier :

```r
source("tests_R.R")
```

### Stata

Ouvrir Stata, définir le répertoire de ce dossier, puis exécuter :

```stata
do tests_STATA.do
```

Les scripts utilisent uniquement des données synthétiques incluses dans le dépôt. Ils ne doivent jamais être exécutés directement sur des microdonnées confidentielles sans environnement autorisé.

## 4. Limites

1. Le plan d'exemple est un plan stratifié à deux degrés simplifié ; il ne valide pas les algorithmes PPS, les unités de certitude, les panels, les strates à PSU unique ou les méthodes de réplication.
2. Le facteur de non-réponse fourni est illustratif et suppose une cellule homogène. Il ne prouve pas l'absence de biais de non-réponse.
3. Le test de variance dépend de la version du package et des options du logiciel. Les sorties doivent être comparées sur un environnement logiciel consigné.
4. Les contrôles de confidentialité sont des contrôles de procédure ; ils ne remplacent pas une analyse formelle du risque de divulgation.
5. Aucun seuil de publication universel n'est imposé. Les seuils doivent être décidés avant diffusion, selon la nature de l'enquête et les règles applicables.

## 5. Critères d'acceptation du lot

- Tous les identifiants sont uniques au niveau attendu.
- Les probabilités de sélection sont comprises entre 0 et 1.
- Les poids de base correspondent à l'inverse des probabilités d'inclusion.
- Les poids finaux sont positifs et finis.
- Les totaux pondérés sont cohérents avec les calculs manuels.
- Le plan de sondage est déclaré avant l'estimation de variance.
- Les résultats pondérés et non pondérés sont identifiés distinctement.
- Les limites de précision et de confidentialité sont documentées.

## 6. Références internes

- Chapitre 5 — Bases de sondage et échantillonnage.
- Chapitre 8 — Pondération.
- Chapitre 9 — Analyse statistique.
- Chapitre 10 — Diffusion.
- PROC-05, PROC-08 et PROC-09 : procédures proposées, non adoptées.
