# Indicateurs de qualité — Pondération

Les indicateurs ci-dessous sont des diagnostics à examiner conjointement. Ils ne sont pas des seuils réglementaires ou institutionnels universels. Les seuils d’alerte doivent être définis pour chaque enquête.

| ID | Indicateur | Formule / définition | Lecture et précaution |
|---|---|---|---|
| IQ08-01 | Taux de calcul des poids de base | Unités échantillonnées avec poids calculé / unités échantillonnées × 100 | Toute unité doit avoir un statut explicable |
| IQ08-02 | Taux de probabilités manquantes | Unités sans probabilité valide / unités sélectionnées × 100 | Une valeur manquante bloque le calcul fiable concerné |
| IQ08-03 | Taux de réponse des unités | Répondants admissibles / unités admissibles échantillonnées × 100 | Définition selon le protocole de l’enquête |
| IQ08-04 | Taux d’éligibilité inconnue | Unités au statut inconnu / unités sélectionnées × 100 | À examiner par strate et groupe |
| IQ08-05 | Facteur moyen de non-réponse | Moyenne des facteurs appliqués aux répondants | Une forte valeur peut signaler une réponse faible ou hétérogène |
| IQ08-06 | Coefficient de variation des poids | Écart-type des poids / moyenne des poids × 100 | Mesure la dispersion, pas le biais |
| IQ08-07 | Rapport poids maximal / minimal | Maximum / minimum des poids positifs | Sensible aux valeurs extrêmes |
| IQ08-08 | Part des poids extrêmes | Unités hors bornes diagnostiques / unités pondérées × 100 | Les bornes doivent être définies et justifiées |
| IQ08-09 | Écart de calage | Estimation pondérée du total auxiliaire − total de référence | Devrait être proche de zéro pour les contraintes imposées, à la tolérance numérique près |
| IQ08-10 | Écart relatif de calage | (Estimation pondérée − référence) / référence × 100 | Non calculable si le total de référence est nul |
| IQ08-11 | Taille effective de Kish (approximation) | (Σw)² / Σ(w²) | Diagnostic simplifié ; ne remplace pas l’analyse complète du plan |
| IQ08-12 | Effet de pondération de Kish | n / n_eff | Ne couvre pas tous les effets du plan complexe |
| IQ08-13 | Écart de somme des poids au benchmark | (Σ poids − population de référence) / référence × 100 | Comparaison pertinente seulement si populations et dates sont compatibles |
| IQ08-14 | Variation des estimations après pondération | Estimation pondérée − estimation non pondérée | L’écart n’est pas en soi une preuve d’erreur |
| IQ08-15 | Taux de dossiers documentés | Dossiers avec méthode, code, sources et diagnostics / dossiers pondérés × 100 | Indicateur de traçabilité, non de validité statistique à lui seul |

## Formules complémentaires

Pour un ensemble de poids positifs \(w_1,\ldots,w_n\) :

\[
\bar w = \frac{1}{n}\sum_{i=1}^{n} w_i
\]

\[
CV(w)=\frac{s_w}{\bar w}\times 100
\]

\[
n_{eff,Kish}=\frac{(\sum_i w_i)^2}{\sum_i w_i^2}
\]

\[
DEFF_{Kish}=\frac{n}{n_{eff,Kish}}
\]

La taille effective de Kish est une approximation liée à la dispersion des poids. Elle ne remplace pas le calcul de variance tenant compte de la stratification, des grappes, des probabilités inégales et de l’estimateur utilisé.

## Règles d’interprétation

1. Examiner les indicateurs par strate, domaine et unité d’analyse, pas seulement au niveau national.
2. Comparer les distributions avant et après chaque ajustement.
3. Ne pas traiter une forte dispersion comme une preuve automatique de mauvaise qualité : elle peut refléter un plan disproportionné ou une correction nécessaire.
4. Ne pas traiter une faible dispersion comme une preuve d’absence de biais.
5. Vérifier la compatibilité des totaux de référence avant d’interpréter l’écart de calage.
6. Toute alerte doit conduire à une investigation documentée, pas à une modification manuelle immédiate.
