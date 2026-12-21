# Analyse détaillée — Chapitre 8 : Pondération

## 1. Positionnement et portée

La pondération est une étape de la production statistique des enquêtes probabilistes. Elle transforme les informations du plan de sondage et les ajustements justifiés en facteurs numériques utilisés pour estimer les caractéristiques de la population cible. Elle n’est pas une opération cosmétique ni une simple correction destinée à faire coïncider les résultats avec des chiffres attendus.

Le chapitre 8 du manuel ONU 2026 correspond au sous-processus 5.6 du GSBPM 5.2. Il traite principalement des enquêtes probabilistes auprès des ménages et des individus. Ses recommandations ne doivent pas être transposées automatiquement aux recensements, aux enquêtes non probabilistes, aux enquêtes auprès des entreprises ou aux statistiques administratives.

## 2. Finalités statistiques

Un système de pondération vise à :
- assurer la cohérence avec les probabilités d’inclusion du plan de sondage ;
- limiter, dans la mesure permise par les informations disponibles, les biais liés à la non-réponse totale et à la sous-couverture ;
- exploiter des informations auxiliaires fiables pour améliorer la précision ;
- préserver autant que possible la stabilité des estimations et la comparabilité des domaines ;
- permettre le calcul correct des estimations et de leur variance en tenant compte du plan de sondage.

Ces objectifs peuvent entrer en tension. Une forte correction de non-réponse ou un calage sur de nombreux totaux peut accroître la dispersion des poids. Une limitation des poids extrêmes peut, à son tour, introduire un biais. Chaque arbitrage doit donc être explicite.

## 3. Principes de construction

Le processus doit être séquentiel, contrôlé et documenté. Chaque ajustement doit avoir un objectif défini, une méthode statistique justifiée et un effet mesuré sur la distribution des poids et les estimations principales.

### 3.1 Poids de sondage ou poids de base

Pour une unité statistique k ayant une probabilité d’inclusion positive connue \(\pi_k\), le poids de base est :

\[
d_k = \frac{1}{\pi_k}
\]

Dans un plan à plusieurs degrés, la probabilité d’inclusion finale est le produit des probabilités conditionnelles aux différents degrés, lorsque cette factorisation correspond au plan effectivement appliqué. Le calcul doit respecter les probabilités de sélection réelles, les strates, les unités primaires, les unités secondaires et les éventuelles probabilités inégales.

Pour un sondage aléatoire simple sans remise de n unités dans une population de taille N, le poids est \(N/n\). Cette formule ne doit pas être utilisée comme raccourci pour un plan stratifié, en grappes ou à probabilités proportionnelles à la taille.

### 3.2 Ajustement pour éligibilité inconnue

Certaines unités tirées peuvent avoir un statut d’éligibilité indéterminé à la clôture du terrain. Les exclure toutes sans analyse peut créer un biais si une partie d’entre elles appartient à la population cible. Un ajustement peut redistribuer leur poids estimé vers les unités dont l’éligibilité est connue.

L’ajustement doit être calculé dans des groupes suffisamment homogènes lorsque les taux d’éligibilité varient selon le territoire, le type d’unité ou d’autres caractéristiques observables. Les règles de classement et les hypothèses doivent être conservées dans le rapport de pondération.

### 3.3 Ajustement pour non-réponse totale

La non-réponse totale concerne une unité échantillonnée qui ne fournit pas de données utilisables pour l’estimation. Elle se distingue de la non-réponse partielle à certaines questions, qui relève plutôt du traitement des données et de l’imputation.

Deux familles de méthodes sont possibles :
- classes d’ajustement définies à partir de caractéristiques disponibles pour répondants et non-répondants ;
- modélisation de la propension à répondre, par exemple au moyen d’une régression logistique, lorsque les variables explicatives sont pertinentes et suffisamment renseignées.

L’inverse de la propension estimée peut servir de facteur d’ajustement. La qualité de cette correction dépend des variables auxiliaires, de la qualité du modèle et de l’hypothèse selon laquelle les différences de réponse sont suffisamment expliquées par les variables observées. La correction ne supprime pas automatiquement tout biais de non-réponse.

Le remplacement d’une unité non répondante sur le terrain ne remplace pas l’analyse de la non-réponse dans le calcul des poids. Les unités de remplacement et les règles appliquées doivent être documentées.

### 3.4 Calage sur des totaux auxiliaires

Le calage ajuste les poids initiaux afin que les estimations pondérées de certaines variables auxiliaires reproduisent des totaux de population connus :

\[
\sum_{k \in r} w_k x_k = X
\]

où \(x_k\) représente les variables auxiliaires observées pour l’unité répondante et \(X\) les totaux de référence connus.

Les variables de calage peuvent notamment concerner le territoire, le milieu de résidence, le sexe, les groupes d’âge ou la taille du ménage, sous réserve de disponibilité, de pertinence et de comparabilité. Les totaux peuvent provenir d’un recensement, de projections démographiques officielles ou d’une source administrative suffisamment fiable.

Avant le calage, il faut vérifier :
- la date de référence et l’actualité des totaux ;
- la définition exacte des variables et des catégories ;
- la couverture géographique et démographique ;
- la compatibilité des concepts entre enquête et source externe ;
- la cohérence des totaux entre eux et avec la population cible.

Un total officiel n’est pas automatiquement un bon total de calage. Une source ancienne, incomplète ou conceptuellement différente peut détériorer les estimations.

### 3.5 Dispersion et poids extrêmes

Les ajustements peuvent produire des poids très élevés, très faibles ou, selon certaines méthodes de calage, éventuellement négatifs. Les poids extrêmes peuvent augmenter la variance et rendre les estimations sensibles à quelques observations.

Le trimming (limitation ou winsorisation selon la méthode) ne doit pas être automatique. Il peut réduire la variance ou faciliter l’interprétation, mais risque de réintroduire du biais. Toute décision doit préciser les seuils, la méthode, les domaines affectés, les effets avant/après et la conservation des contraintes de calage lorsque cela est requis.

La normalisation des poids pour que leur somme égale l’effectif répondant n’est pas une opération neutre pour l’estimation des totaux. Elle fait perdre l’échelle nécessaire à l’estimation des effectifs de population. Les poids ne doivent pas être arrondis à des entiers pour des raisons de présentation.

### 3.6 Diagnostics et validation

Le contrôle ne se limite pas à vérifier que les poids sont positifs. Il doit examiner :
- la distribution des poids à chaque étape ;
- les minima, maxima, moyenne, médiane et quantiles ;
- la somme des poids et sa comparaison avec des références pertinentes ;
- les facteurs d’ajustement par strate et domaine ;
- les taux de réponse et les classes de réponse ;
- la reproduction des totaux de calage ;
- l’effet de la pondération sur les estimations et leur précision ;
- la taille effective de l’échantillon et les effets de plan ;
- les éventuelles cellules vides, colinéarités et instabilités numériques.

Une anomalie doit être investiguée et tracée. Il ne faut pas modifier les poids manuellement pour faire disparaître un signal sans en comprendre la cause.

## 4. Thèmes spécialisés

### 4.1 Enquêtes longitudinales et panels

Les poids transversaux d’une vague visent la population de référence de cette vague. Les poids longitudinaux visent les unités ou personnes suivies dans le temps et doivent tenir compte de l’attrition. Les deux objectifs ne sont pas interchangeables. Les modèles de réponse peuvent exploiter l’historique des vagues précédentes, mais leur validité dépend de la qualité des informations conservées et de la définition de la population longitudinale.

### 4.2 Échantillons combinés ou cumulés

Le regroupement de plusieurs vagues, enquêtes ou échantillons exige de définir la population et la période de référence de l’estimation. Il faut examiner les probabilités de sélection, les chevauchements, les périodes de collecte, les changements de questionnaire et les poids d’origine. Un simple empilement de fichiers ne produit pas automatiquement un échantillon combiné valide.

### 4.3 Échantillons non probabilistes

Le chapitre évoque l’adaptation de techniques de pondération aux échantillons non probabilistes. Ces méthodes reposent sur des hypothèses supplémentaires concernant la sélection, les variables auxiliaires et la couverture. Elles ne transforment pas rétroactivement un échantillon de convenance en échantillon probabiliste. Les résultats doivent être identifiés comme dépendants d’un modèle et accompagnés d’une présentation transparente des limites.

## 5. Étude de cas : Éthiopie

Le manuel présente l’expérience de l’ESPS-5 en Éthiopie, notamment l’ajustement de poids pour des zones d’énumération non visitées, la non-réponse des ménages, le calage intégré des poids ménages et individus et le traitement des poids extrêmes. L’intérêt de ce cas est méthodologique : il montre comment documenter les arbitrages lorsque les données de terrain et les sources de totaux de population présentent des limites.

Les chiffres et seuils de cette étude ne doivent pas être repris comme paramètres applicables à Djibouti. Ils illustrent une démarche contextualisée et non des valeurs universelles.

## 6. Documentation et diffusion

Le rapport de pondération doit présenter le plan de sondage, les unités d’analyse, les probabilités d’inclusion, les étapes successives, les variables auxiliaires, les totaux de calage, les modèles, les diagnostics et les décisions de trimming. Les fichiers de microdonnées doivent clairement identifier les poids finaux correspondant à chaque unité d’analyse.

Les poids intermédiaires peuvent être conservés dans l’environnement de production pour assurer la reproductibilité, mais leur diffusion doit être décidée et documentée afin d’éviter la confusion des utilisateurs. Les poids finaux ne doivent pas être arrondis ni normalisés sans justification statistique explicite.

## 7. Correspondance avec le GSBPM

Le chapitre 8 du manuel ONU détaille le sous-processus 5.6 « Calculate weights » de la phase 5 « Process » du GSBPM 5.2. La pondération doit être reliée aux étapes antérieures (plan de sondage, collecte, traitement) et aux étapes suivantes (analyse, estimation de variance et diffusion). Les poids ne peuvent être correctement calculés sans documentation fiable du plan réellement exécuté.

## 8. Points de vigilance pour Djibouti

- Ne jamais supposer que les probabilités de sélection sont égales sans preuve dans le plan de sondage.
- Ne pas confondre poids ménage, poids individu et poids d’autres unités.
- Vérifier les sources démographiques et administratives avant leur utilisation comme totaux de calage.
- Examiner séparément les résultats nationaux et les domaines régionaux lorsque les tailles d’échantillon le permettent.
- Documenter les zones inaccessibles, les unités non visitées, les remplacements et les non-réponses.
- Ne pas produire de poids régionaux autonomes sans définir la population cible et le plan de sondage correspondant.
- Assurer la confidentialité des données auxiliaires et des fichiers de liaison.
- Faire valider les choix par un statisticien compétent en sondage et en estimation.

## 9. Références principales

- United Nations Statistics Division (2026), *Handbook of Surveys on Households and Individuals: Foundations and Emerging Approaches*, chapitre 8, sections 8.1 à 8.6.
- UNECE (2025), *Generic Statistical Business Process Model (GSBPM), Version 5.2*, sous-processus 5.6.
- Horvitz, D.G. et Thompson, D.J. (1952), “A Generalization of Sampling Without Replacement from a Finite Universe”, *Journal of the American Statistical Association*, 47(260), 663–685.
- Deville, J.-C. et Särndal, C.-E. (1992), “Calibration Estimators in Survey Sampling”, *Journal of the American Statistical Association*, 87(418), 376–382.
- Valliant, R., Dever, J.A. et Kreuter, F. (2018), *Practical Tools for Designing and Weighting Survey Samples*, 2e édition, Springer.
