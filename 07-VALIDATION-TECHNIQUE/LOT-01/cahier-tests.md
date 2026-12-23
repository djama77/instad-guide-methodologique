# Cahier des tests — LOT 1

**Données :** synthétiques, 24 lignes. **Décision :** les tests doivent être exécutés et les versions logicielles consignées avant de marquer le lot comme validé.

| ID | Domaine | Test | Résultat attendu | Gravité si échec |
|---|---|---|---|---|
| T01 | Identifiants | Unicité de l'identifiant ménage | 24 identifiants uniques | Critique |
| T02 | Base | Probabilités par degré positives et ≤ 1 | Aucune valeur hors domaine | Critique |
| T03 | Poids | Calcul de 1/(pi1×pi2) | Poids de base égal à 4 pour chaque ligne | Critique |
| T04 | Non-réponse | Facteur 1/0,80 | 1,25 ; hypothèse pédagogique | Majeure |
| T05 | Estimation | Moyenne pondérée avec poids constants | Égale à la moyenne simple | Majeure |
| T06 | Total | Somme pondérée | Égale à 4 fois la somme des valeurs | Majeure |
| T07 | Variance | Déclaration de 2 strates et 8 PSU | Erreur-type finie, sortie du plan disponible | Critique |
| T08 | Reproductibilité | Réexécution du script | Résultats identiques sous mêmes versions | Majeure |
| T09 | Domaine | Estimation par strate | Population et dénominateur précisés | Majeure |
| T10 | Confidentialité | Examen des tableaux avant diffusion | Aucun détail permettant une divulgation non autorisée | Critique |

## Calculs manuels de référence

- Probabilité globale : 0,5 × 0,5 = 0,25.
- Poids de base : 1 / 0,25 = 4.
- Facteur de non-réponse hypothétique : 1 / 0,80 = 1,25.
- Poids ajusté hypothétique : 4 × 1,25 = 5.
- Moyenne de la variable y : 21,5.
- Total pondéré avec poids 4 : 2 064.

## Journal d'exécution à compléter

| Logiciel / version | Date | Script | Tests réussis | Échecs | Testeur / revue |
|---|---|---|---:|---:|---|
| R / package survey | À renseigner | tests_R.R | — | — | — |
| Stata | À renseigner | tests_STATA.do | — | — | — |

**Important :** le dépôt contient les scripts, mais les tests ne sont pas déclarés réussis tant qu'ils n'ont pas été exécutés dans un environnement R et Stata. Un contrôle syntaxique CI ne remplace pas l'exécution des logiciels statistiques.
