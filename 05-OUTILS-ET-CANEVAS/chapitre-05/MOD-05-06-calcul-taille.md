# MOD-05-06 — Fiche de calcul de la taille de l'échantillon

**Statut :** modèle proposé ; formules simplifiées à adapter au plan.

## A. Paramètres
| Paramètre | Symbole | Valeur | Justification / source |
|---|---|---:|---|
| Confiance | 1-α | | |
| Quantile | Z | | |
| Proportion anticipée | p | | |
| Marge absolue | e | | |
| Population | N | | |
| Effet de plan | DEFF | | |
| Taux de réponse | r | | |

## B. Calcul de référence
Pour une proportion sous sondage aléatoire simple :
n0 = Z² p(1-p) / e²

Correction de population finie, si justifiée :
n1 = n0 / [1 + (n0-1)/N]

Ajustement indicatif :
n_sélection = n1 × DEFF / r

Cette approximation n'est pas un calcul complet pour un plan complexe. Examiner la variance, les degrés, les strates, les grappes, les domaines, les coûts et les probabilités inégales.

## C. Domaines
| Domaine | Paramètre de précision | Taille calculée | Taille retenue | Justification |
|---|---|---:|---:|---|

## D. Vérifications
Hypothèses sourcées ; DEFF justifié ; non-réponse définie ; domaines suffisants ; allocation cohérente ; budget et terrain examinés.

## E. Décision
Taille calculée ; taille sélectionnée ; questionnaires complets visés ; écart expliqué ; auteur et revue.