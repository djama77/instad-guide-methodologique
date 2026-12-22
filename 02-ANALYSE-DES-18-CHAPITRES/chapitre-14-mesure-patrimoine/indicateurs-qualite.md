# Indicateurs de qualité — Chapitre 14

Les indicateurs sont à calculer par catégorie d'actif/passif, par type de valeur et, lorsque les effectifs le permettent, par domaine d'étude. Ils ne doivent pas être interprétés isolément.

| ID | Indicateur | Formule / définition | Précaution |
|---|---|---|---|
| QPAT-01 | Taux de réponse à l’unité | ménages répondants / ménages éligibles contactés × 100 | Définir les cas éligibles et inconnus |
| QPAT-02 | Taux de réponse par item | réponses exploitables / unités éligibles à la question × 100 | Exclure les filtres non applicables |
| QPAT-03 | Taux de refus par item | refus / unités éligibles × 100 | Distinguer refus et « ne sait pas » |
| QPAT-04 | Taux « ne sait pas » | réponses inconnues / unités éligibles × 100 | Peut signaler une question difficile |
| QPAT-05 | Taux de valeur déclarée | valeurs directement déclarées / valeurs observées × 100 | Séparer des valeurs imputées |
| QPAT-06 | Taux de fourchettes | valeurs recueillies par intervalle / réponses de valeur × 100 | Les intervalles réduisent la précision |
| QPAT-07 | Taux d’imputation | valeurs imputées / valeurs finales × 100 | Ventiler par catégorie et méthode |
| QPAT-08 | Taux de propriété partagée | actifs avec plusieurs détenteurs / actifs déclarés × 100 | Dépend de la définition de l’actif |
| QPAT-09 | Taux de détenteur identifié | actifs avec détenteur renseigné / actifs déclarés × 100 | L’identité nominative n’est pas nécessaire dans les fichiers analytiques |
| QPAT-10 | Cohérence des parts | actifs dont les parts renseignées totalisent 100 % / actifs en copropriété × 100 | Prévoir les parts inconnues et droits distincts |
| QPAT-11 | Taux de valeurs invalides | valeurs hors règles de validité / valeurs saisies × 100 | Les valeurs extrêmes ne sont pas automatiquement invalides |
| QPAT-12 | Écart somme / total déclaré | (somme des valeurs détaillées − total déclaré) / total déclaré × 100 | Non calculable si total nul ou manquant |
| QPAT-13 | Taux de dette rattachée | dettes associées à un actif / dettes déclarées × 100 | Une dette peut ne pas être liée à un actif identifié |
| QPAT-14 | Taux de date de référence renseignée | observations avec date de référence valide / observations × 100 | La date doit être commune et explicite |
| QPAT-15 | Taux de couverture des catégories | catégories renseignées / catégories prévues applicables × 100 | Ne mesure pas la représentativité |
| QPAT-16 | Part des observations extrêmes | observations identifiées comme extrêmes / observations valides × 100 | Examiner avant traitement |
| QPAT-17 | Variation après traitement | (agrégat traité − agrégat initial) / agrégat initial × 100 | Définir l’agrégat et analyser les valeurs nulles |
| QPAT-18 | Écart de cohérence actifs-passifs | patrimoine net calculé vs contrôles comptables internes | Le patrimoine net peut être négatif |
| QPAT-19 | Taux de dossiers incomplets | dossiers sans variables essentielles / dossiers éligibles × 100 | Définir les variables essentielles |
| QPAT-20 | Durée médiane du module | médiane des durées complètes | Comparer par mode et profil de répondant |
| QPAT-21 | Taux d’abandon du module | modules interrompus / modules commencés × 100 | Distinguer interruption technique |
| QPAT-22 | Taux de corrections manuelles | enregistrements corrigés manuellement / enregistrements contrôlés × 100 | Conserver journal et motif |
| QPAT-23 | Taux d’appariement documenté | appariements conformes au protocole / appariements effectués × 100 | Un taux élevé ne garantit pas la légalité |
| QPAT-24 | Incidents de confidentialité | nombre d’incidents enregistrés | Indicateur de sécurité, cible zéro ; documenter les incidents |
| QPAT-25 | Couverture des métadonnées | variables patrimoniales documentées / variables patrimoniales publiées × 100 | Évaluer contenu et actualisation |
| QPAT-26 | Taux de cellules supprimées | cellules supprimées pour confidentialité / cellules candidates × 100 | À interpréter avec le plan de diffusion |

## Règles d'interprétation

Aucun seuil universel n'est fixé ici. Les seuils d'alerte doivent être définis après le pilote et selon les objectifs, la catégorie d'actif, le mode de collecte et la précision attendue. Une faible non-réponse ne garantit pas une bonne valorisation ; un taux élevé de valeurs extrêmes ne justifie pas leur suppression. Les indicateurs de qualité doivent être complétés par la revue des distributions, des poids, des erreurs d'échantillonnage et des risques de divulgation.
