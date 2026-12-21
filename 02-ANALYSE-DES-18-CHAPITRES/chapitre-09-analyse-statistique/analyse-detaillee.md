# Analyse détaillée — Chapitre 9 : Analyse statistique

## 1. Objet et portée

Le chapitre 9 du *Handbook of Surveys on Households and Individuals* présente les principes et méthodes d’analyse des données d’enquêtes auprès des ménages et des individus. Il couvre la préparation de l’analyse, la prise en compte du plan de sondage, les statistiques descriptives, les associations entre variables catégorielles, les modèles de régression, les tableaux, la visualisation et plusieurs défis méthodologiques émergents.

L’objectif n’est pas seulement de calculer des statistiques à partir d’un fichier. Il s’agit de produire des estimations valides pour une population cible, d’en mesurer l’incertitude, d’interpréter les résultats avec prudence et de rendre les méthodes reproductibles.

Le périmètre principal concerne les enquêtes probabilistes. Les méthodes présentées ne s’appliquent pas sans adaptation aux recensements, aux fichiers administratifs, aux échantillons de convenance ou à toutes les opérations statistiques.

## 2. Planification et préparation de l’analyse

La planification de l’analyse doit commencer avant la collecte. Elle doit traduire les objectifs de l’enquête en questions analytiques, indicateurs, populations de référence, domaines de résultats et produits attendus.

### 2.1 Plan de tabulation

Le plan de tabulation précise les tableaux et indicateurs prioritaires, les variables nécessaires, les catégories, les désagrégations, les périodes de référence et les mesures de précision attendues. Il permet de vérifier que le questionnaire, l’échantillon et les données collectées permettent réellement de répondre aux besoins.

Le plan doit distinguer :
- les résultats principaux prévus dans les termes de référence ;
- les résultats secondaires utiles à l’analyse ;
- les analyses exploratoires qui ne sont pas garanties à l’avance ;
- les désagrégations qui ne seront publiées que si les effectifs et la précision le permettent.

### 2.2 Préparation des données et métadonnées

Avant l’analyse, vérifier la version du fichier, les identifiants, les valeurs manquantes, les filtres, les unités, les périodes de référence, les pondérations et les variables de plan de sondage. Le dictionnaire des variables, les classifications et les règles de dérivation doivent être accessibles.

L’analyste doit connaître les changements de questionnaire, les éventuelles ruptures de collecte, les corrections et imputations réalisées, les limites de couverture et les décisions de pondération. Une variable portant le même nom dans deux enquêtes ne garantit pas que son concept ou sa mesure soit identique.

### 2.3 Reproductibilité

Chaque résultat publié doit pouvoir être relié à un fichier d’entrée identifié, à une version de code, à des paramètres et à une date d’exécution. Les traitements manuels non documentés et les modifications directes des fichiers sources sont à proscrire.

## 3. Prise en compte du plan de sondage

### 3.1 Pourquoi le plan compte

Les enquêtes ménages utilisent fréquemment la stratification, le sondage en grappes, plusieurs degrés de sélection et des probabilités inégales. Ignorer ces caractéristiques peut produire des estimations ponctuelles inadéquates et, surtout, des erreurs-types, intervalles de confiance et tests incorrects.

Pour une enquête probabiliste, l’analyse doit intégrer, selon le plan effectivement exécuté :
- le poids final correspondant à l’unité analysée ;
- les strates ;
- les unités primaires d’échantillonnage (PSU) ;
- les éventuelles unités de second degré ou informations de réplication ;
- les règles de domaine et les corrections propres à l’opération.

Les variables de plan doivent être conservées dans les fichiers analytiques, même si elles ne figurent pas dans les tableaux destinés au public.

### 3.2 Estimation pondérée

Pour une variable y observée sur les unités échantillonnées, une moyenne pondérée de type ratio peut s’écrire :

\[
\hat{\bar{Y}}=\frac{\sum_{i\in s} w_i y_i}{\sum_{i\in s} w_i}
\]

et une proportion estimée :

\[
\hat{P}=\frac{\sum_{i\in s} w_i I(y_i\in A)}{\sum_{i\in s} w_i}
\]

où w_i est le poids approprié et I(.) une fonction indicatrice. Les formules exactes et estimateurs doivent correspondre à la population et au plan de sondage. Les totaux, moyennes et ratios peuvent nécessiter des estimateurs distincts.

### 3.3 Variance et précision

L’incertitude d’échantillonnage doit être estimée en tenant compte de la stratification, de la mise en grappes, des probabilités inégales et des corrections pertinentes. Selon le plan et les outils disponibles, les méthodes peuvent inclure la linéarisation de Taylor ou des méthodes de réplication (jackknife, bootstrap adapté, BRR).

Une erreur-type calculée comme si les observations étaient issues d’un échantillon aléatoire simple peut sous-estimer ou surestimer l’incertitude. Les degrés de liberté et le nombre de PSU par strate doivent être pris en compte dans les tests et intervalles.

### 3.4 Domaines d’étude

Une estimation pour un sous-groupe (par exemple une région, un sexe ou une classe d’âge) doit être réalisée comme une estimation de domaine à partir du plan global, et non en supprimant arbitrairement les autres unités avant de définir le plan. Les petits effectifs, les strates sans PSU répondante et les domaines rares peuvent rendre l’estimation instable.

### 3.5 Comparer analyses avec et sans plan

Une comparaison exploratoire entre estimations tenant compte du plan et estimations naïves peut illustrer l’importance du plan. Toutefois, les résultats finaux et leur interprétation doivent reposer sur l’approche adaptée au plan. La comparaison ne justifie pas de choisir la méthode qui donne le résultat le plus attendu.

## 4. Paramètres descriptifs

L’analyse descriptive résume les caractéristiques de la population cible. Elle peut comprendre les fréquences, proportions, totaux, moyennes, médianes, quantiles, ratios, distributions et indicateurs synthétiques.

### 4.1 Fréquences et proportions

Pour les variables catégorielles, présenter les effectifs non pondérés, les estimations pondérées et, lorsque pertinent, les proportions. Préciser le dénominateur, la population de référence et le traitement des non-réponses.

### 4.2 Moyennes et totaux

Les moyennes et totaux doivent utiliser le poids et l’estimateur correspondant à l’unité d’analyse. Pour les variables monétaires, préciser l’unité, la période, le traitement des valeurs extrêmes et, si nécessaire, les ajustements de prix.

### 4.3 Médianes et quantiles

Les médianes et quantiles décrivent les distributions asymétriques et les phénomènes où la moyenne est peu représentative. Leur estimation et leur variance doivent être adaptées au plan. Il faut préciser les règles de traitement des valeurs manquantes et des observations extrêmes.

### 4.4 Pauvreté, inégalité et polarisation

Les indices de pauvreté (par exemple les familles FGT), les mesures d’inégalité (Gini, Theil, Atkinson) et les mesures de polarisation peuvent être calculés à partir d’enquêtes appropriées. Leur validité dépend de la définition du bien-être, du seuil, de l’unité d’analyse, de la qualité des revenus ou dépenses, des prix, des poids et de la méthode d’estimation de la variance. Les choix conceptuels doivent être documentés avant de comparer des résultats.

## 5. Associations entre variables catégorielles

Les tableaux de contingence permettent d’étudier la distribution conjointe de deux variables catégorielles. Ils peuvent présenter des effectifs, proportions en ligne, en colonne ou sur l’ensemble de la population.

L’analyse doit distinguer :
- la description d’une association ;
- le test d’une hypothèse d’indépendance ;
- l’interprétation substantielle de l’association.

Les tests du chi-deux classiques ne doivent pas être appliqués sans adaptation à un plan complexe. Des tests de Rao–Scott ou d’autres tests conçus pour les enquêtes complexes peuvent être nécessaires. Les effectifs faibles, cellules rares, catégories ordonnées et comparaisons multiples doivent être examinés. Une association statistique ne démontre pas une relation causale.

## 6. Régression et modélisation des données d’enquête

Les modèles permettent d’étudier les relations entre une variable dépendante et un ensemble de variables explicatives. Le choix du modèle dépend du type de résultat et de la question : régression linéaire, logistique, modèles pour variables catégorielles ou de comptage, entre autres.

### 6.1 Poids et plan dans les modèles

Pour une inférence portant sur la population, les poids et les caractéristiques du plan doivent être pris en compte selon l’approche statistique retenue. La pondération ne consiste pas simplement à ajouter une colonne de poids dans n’importe quel logiciel. Les options de variance, de stratification et de grappes doivent être spécifiées et vérifiées.

Il faut distinguer les modèles orientés vers l’inférence de population et les modèles orientés vers des relations conditionnelles ou prédictives. Les choix de pondération et les interprétations peuvent différer ; ils doivent être explicités.

### 6.2 Spécification et diagnostics

Documenter la variable dépendante, les variables explicatives, les catégories de référence, les transformations, les interactions, les observations exclues et les hypothèses. Examiner la colinéarité, les résidus, l’ajustement, les valeurs influentes, les données manquantes et la stabilité des coefficients.

Les coefficients doivent être accompagnés d’erreurs-types ou d’intervalles adaptés au plan. Les résultats d’un modèle ne doivent pas être présentés comme des effets causaux sans stratégie d’identification appropriée.

## 7. Tableaux statistiques

Les tableaux doivent être conçus en fonction de l’utilisateur et de la décision à éclairer. Ils doivent avoir un titre explicite, une population de référence, une période, des unités, des libellés compréhensibles, des notes et une source.

Les tableaux de présentation mettent en évidence les résultats essentiels. Les tableaux de référence offrent des détails plus complets. Dans les deux cas, éviter la surcharge, les catégories ambiguës et les décimales injustifiées.

Pour les estimations d’enquête, présenter selon le besoin :
- estimation pondérée ;
- effectif non pondéré ;
- erreur-type, intervalle de confiance ou coefficient de variation ;
- note de fiabilité, suppression ou avertissement ;
- dénominateur et champ de l’indicateur.

Une estimation peu précise ne doit pas être publiée sans signalement. Les règles de suppression ou de signalement doivent être définies à l’avance et appliquées de façon cohérente.

## 8. Visualisation des données

Les graphiques doivent représenter fidèlement les estimations et leur incertitude. Les poids sont nécessaires lorsque le graphique vise à représenter la population à partir d’une enquête pondérée. Les intervalles de confiance ou barres d’erreur sont utiles lorsque la précision est importante.

Choisir le graphique en fonction de la nature des données : barres pour les catégories, histogrammes pour les distributions, courbes pour les séries temporelles, nuages de points pour les relations entre variables. Les axes, unités, légendes, périodes, sources et notes doivent être explicites.

Éviter les effets 3D, les axes tronqués trompeurs, les palettes illisibles, les catégories surchargées et les cartes dont les surfaces suggèrent des comparaisons non pertinentes. Une carte doit utiliser des dénominateurs et classifications territoriales cohérents ; les petites populations doivent être signalées lorsque la précision est faible.

## 9. Défis méthodologiques

### 9.1 Échantillons non probabilistes

Les données non probabilistes ne disposent pas nécessairement de probabilités d’inclusion connues. Les inférences dépendent alors d’hypothèses de modèle, de variables auxiliaires et de méthodes d’ajustement. Les estimations doivent être identifiées comme telles, accompagnées des hypothèses, diagnostics et limites. Une pondération ou un calage ne transforme pas automatiquement un échantillon de convenance en échantillon probabiliste.

### 9.2 Estimation sur petits domaines

Les estimations directes peuvent être instables lorsque les effectifs d’un domaine sont faibles. Les méthodes indirectes ou modèles d’estimation sur petits domaines peuvent améliorer la précision sous certaines hypothèses, mais nécessitent des données auxiliaires fiables, une validation, une analyse de sensibilité et une communication claire de la part modélisée.

### 9.3 Données liées

L’appariement d’enquêtes avec des données administratives, géographiques ou d’autres sources peut enrichir l’analyse, mais pose des questions de couverture, de qualité de liaison, de compatibilité conceptuelle, de confidentialité et de biais de sélection. Les taux de liaison, faux appariements, non-appariements et changements de définition doivent être évalués.

## 10. Application au contexte djiboutien

Pour chaque enquête, l’INSTAD devrait disposer d’un plan d’analyse validé, d’un dictionnaire de données, des poids et variables de plan, d’un script reproductible et d’un rapport de précision. Les analyses régionales, notamment pour les régions de l’intérieur, doivent être conditionnées par la conception de l’échantillon et la précision obtenue ; elles ne peuvent être garanties par la seule présence de données dans le fichier.

Les comparaisons temporelles doivent vérifier la stabilité des définitions, questionnaires, populations, périodes, méthodes de pondération et plans de sondage. Les résultats issus de sources administratives et d’enquêtes doivent être clairement distingués.

## 11. Références principales

- United Nations Statistics Division (2026), *Handbook of Surveys on Households and Individuals: Foundations and Emerging Approaches*, chapitre 9, sections 9.1 à 9.9.
- UNECE (2019), *Generic Statistical Business Process Model (GSBPM), Version 5.1*.
- UNECE (2025), *Generic Statistical Business Process Model (GSBPM), Version 5.2*.
- Heeringa, S. G., West, B. T. et Berglund, P. A. (2017), *Applied Survey Data Analysis*, 2e édition, Chapman & Hall/CRC.
- Korn, E. L. et Graubard, B. I. (1999), *Analysis of Health Surveys*, Wiley.
- Lohr, S. L. (2021), *Sampling: Design and Analysis*, 3e édition, Chapman & Hall/CRC.
- Lumley, T. (2010), *Complex Surveys: A Guide to Analysis Using R*, Wiley.
