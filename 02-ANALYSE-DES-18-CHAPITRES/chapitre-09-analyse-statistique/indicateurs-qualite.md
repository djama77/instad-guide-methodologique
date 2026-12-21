# Indicateurs de qualité — Analyse statistique

Les indicateurs ci-dessous sont des contrôles proposés. Les seuils de publication doivent être définis selon l’enquête, le domaine, la méthode et les règles institutionnelles applicables. Aucun seuil numérique universel n’est fixé ici.

| ID | Indicateur | Définition / formule | Précaution |
|---|---|---|---|
| IQ09-01 | Couverture du plan d’analyse | Indicateurs produits / indicateurs prévus × 100 | Expliquer les indicateurs non produits |
| IQ09-02 | Taux de variables documentées | Variables analysées avec métadonnées / variables analysées × 100 | La documentation doit être sémantique |
| IQ09-03 | Taux de dossiers avec poids | Dossiers éligibles avec poids valide / dossiers éligibles × 100 | Par unité d’analyse |
| IQ09-04 | Taux d’unités avec plan complet | Unités disposant des variables de plan requises / unités analysées × 100 | Dépend du plan |
| IQ09-05 | Écart pondéré/non pondéré | Estimation pondérée − estimation non pondérée | L’écart n’est pas un indicateur de biais à lui seul |
| IQ09-06 | Erreur-type | Écart-type estimé de l’estimateur | Méthode compatible avec le plan |
| IQ09-07 | Largeur d’intervalle de confiance | Borne supérieure − borne inférieure | Dépend du niveau de confiance et des degrés de liberté |
| IQ09-08 | Coefficient de variation | Erreur-type / estimation × 100 | Instable si estimation proche de zéro |
| IQ09-09 | Effet de plan | Variance sous plan complexe / variance de référence SRS | Référence et estimateur à préciser |
| IQ09-10 | Taux d’estimations signalées | Estimations signalées / estimations publiables examinées × 100 | Un taux élevé peut refléter un plan de qualité variable ou une transparence accrue |
| IQ09-11 | Complétude des dénominateurs | Indicateurs avec dénominateur défini / indicateurs publiés × 100 | Contrôle de définition |
| IQ09-12 | Taux de tableaux reproductibles | Tableaux régénérés par script / tableaux publiés × 100 | Vérifier les valeurs et notes |
| IQ09-13 | Taux de graphiques pondérés lorsque requis | Graphiques conformes / graphiques nécessitant pondération × 100 | Selon objectif de représentation |
| IQ09-14 | Complétude des diagnostics de modèle | Modèles avec diagnostics / modèles publiés × 100 | Diagnostics adaptés au type de modèle |
| IQ09-15 | Taux d’analyses comparables documentées | Comparaisons avec fiche de comparabilité / comparaisons publiées × 100 | Ne pas forcer une comparabilité inexistante |
| IQ09-16 | Taux de résultats avec limites explicitées | Résultats avec note de limites / résultats publiés × 100 | Contrôle éditorial |
| IQ09-17 | Reproductibilité des sorties | Sorties identiques ou expliquées lors de la réexécution / sorties testées × 100 | Tenir compte des versions logicielles |
| IQ09-18 | Taux de validations méthodologiques | Produits relus et validés / produits soumis à validation × 100 | Validation et production doivent être tracées |

## Formules

Pour une estimation \(\hat\theta\) et son erreur-type \(SE(\hat\theta)\) :

\[
CV(\hat\theta)=\frac{SE(\hat\theta)}{|\hat\theta|}\times100
\]

Pour un intervalle de confiance \([L,U]\) :

\[
Largeur(IC)=U-L
\]

Pour l’effet de plan :

\[
DEFF=\frac{Var_{plan}(\hat\theta)}{Var_{SRS}(\hat\theta)}
\]

L’effet de plan dépend de l’estimateur, de la variable, du domaine et de la référence SRS utilisée. Il ne doit pas être présenté comme une propriété unique et constante de toute l’enquête.

## Règles d’interprétation

1. Toujours examiner l’effectif non pondéré et la précision avec l’estimation pondérée.
2. Les intervalles de confiance doivent tenir compte des degrés de liberté et de la structure du plan.
3. Une estimation proche de zéro peut avoir un CV non interprétable ; signaler alors les limites de cet indicateur.
4. Les seuils d’alerte et règles de suppression doivent être documentés avant publication.
5. Une estimation précise n’est pas nécessairement exempte de biais non échantillonnal.
