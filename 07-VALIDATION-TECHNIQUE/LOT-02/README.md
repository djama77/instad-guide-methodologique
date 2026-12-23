# LOT 2 — Validation des plans de sondage

**Version :** 1.0 — 23 décembre 2026  
**Statut :** scénarios et scripts pédagogiques sur données synthétiques ; non validés institutionnellement.

## Objectif
Tester les propriétés fondamentales de quatre plans : sondage aléatoire simple sans remise, sondage stratifié, sondage en grappes et sondage à deux degrés. Le lot inclut aussi un calcul itératif des probabilités PPS avec unité(s) de certitude.

## Fichiers
- `cadre_synthetique.csv` : population fictive de 160 ménages, 4 strates, 8 PSU par strate, 5 ménages par PSU.
- `tests_R.R` : tests des probabilités, poids, sélection PPS systématique et plans complexes.
- `tests_STATA.do` : tirages illustratifs reproductibles, poids et déclarations `svyset`.
- `cahier-tests.md` : 12 tests, valeurs attendues et limites.

## Exécution
R : installer `survey` puis `source("tests_R.R")`.  
Stata : exécuter `do tests_STATA.do` depuis le répertoire du lot.

## Plans et hypothèses
1. SRS ménage : exemple théorique de 30 ménages tirés parmi 160, pi=30/160.
2. Stratifié à deux degrés : 2 PSU tirées parmi 8 dans chaque strate, puis 3 ménages parmi 5 dans chaque PSU retenue. pi=2/8 × 3/5 = 0,15 ; poids de base=6,6667.
3. En grappes à un degré : 3 PSU tirées parmi 8 dans chaque strate, tous les ménages des PSU retenues sont observés. pi=3/8 ; poids=8/3.
4. PPS : calcul des pi d'inclusion de premier degré par méthode itérative avec certitude. L'exemple vérifie que les probabilités somment à la taille d'échantillon et que les unités de certitude ont pi=1. Le tirage PPS systématique est illustratif ; l'algorithme doit être confronté au logiciel/procédé de tirage retenu avant usage de production.

## Limites
- Les cadres sont complets et sans erreurs de couverture ; ce n'est pas une hypothèse réaliste garantie.
- Les exemples supposent des sélections aléatoires indépendantes entre strates.
- Le plan à deux degrés utilise des fractions fixes simples ; les poids ne comportent ni ajustement de non-réponse ni calage.
- Le code ne traite pas toutes les configurations de PPS sans remise, les strates à PSU unique, les probabilités conjointes d'ordre supérieur ni les variances de tous les estimateurs PPS.
- Ne pas extrapoler les chiffres de cet exemple à une enquête réelle à Djibouti.
