# Cahier des tests — LOT 2

Tous les chiffres sont pédagogiques et proviennent du cadre synthétique du lot.

| ID | Test | Résultat attendu | Criticité |
|---|---|---|---|
| T01 | SRS sans remise, 30/160 | pi=0,1875 ; poids=5,3333 | Critique |
| T02 | Deux degrés, 2/8 PSU puis 3/5 ménages | pi=0,15 ; poids=6,6667 | Critique |
| T03 | Grappes à un degré, 3/8 PSU | pi=0,375 ; poids=2,6667 | Critique |
| T04 | PPS avec unité de certitude | pi de l'unité certaine=1 | Critique |
| T05 | Somme des pi PPS | Somme=taille d'échantillon=3 | Critique |
| T06 | Tirage PPS systématique | Trois PSU sélectionnées, dont l'unité certaine | Majeure |
| T07 | Tirages reproductibles | Même graine, même échantillon | Majeure |
| T08 | Sélection à deux degrés | 8 PSU et 24 ménages sélectionnés | Critique |
| T09 | Poids inverse de pi | Valeurs conformes aux calculs | Critique |
| T10 | Déclaration du plan complexe | Strates et PSU déclarées avant estimation | Critique |
| T11 | Variance | Erreur-type finie, méthode consignée | Critique |
| T12 | Documentation | Population, unité, fraction et limites explicitées | Majeure |

## Calculs manuels

- SRS : 30/160 = 0,1875 ; poids = 160/30 = 5,3333.
- Deux degrés : (2/8)×(3/5) = 0,15 ; poids = 6,6667.
- Grappes : 3/8 = 0,375 ; poids = 2,6667.
- PPS : tailles 120, 60, 40, 30, 20, 10, 10, 10 ; taille totale 300 ; échantillon 3.
- Après inclusion certaine de la première PSU, les probabilités des autres PSU sont calculées sur les deux places restantes : 2×M_i/180. Elles somment à 2 ; avec l'unité certaine, la somme globale vaut 3.

## Journal d'exécution

| Logiciel / version | Date | Tests exécutés | Réussis | Échecs | Opérateur |
|---|---|---:|---:|---:|---|
| R + survey | À renseigner | — | — | — | — |
| Stata | À renseigner | — | — | — | — |

Les scripts doivent être exécutés avant de conclure à une validation. Les contrôles de formules seuls ne prouvent pas la validité d'un algorithme de tirage PPS ou de variance pour toutes les configurations.
