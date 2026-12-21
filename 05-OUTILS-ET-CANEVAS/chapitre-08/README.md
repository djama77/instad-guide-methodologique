# Canevas et outils — Chapitre 8 : Pondération

Les modèles ci-dessous sont des supports proposés. Ils doivent être adaptés au protocole et au plan de chaque enquête.

## CAN-08-01 — Fiche de définition des unités et populations

| Champ | Valeur à renseigner |
|---|---|
| Nom de l’enquête / vague | |
| Population cible | |
| Population effectivement couverte | |
| Unité d’échantillonnage à chaque degré | |
| Unité d’analyse | |
| Domaine(s) d’estimation | |
| Période de référence | |
| Source et date du plan de sondage | |
| Responsable méthodologique | |

## CAN-08-02 — Tableau des probabilités d’inclusion

| Identifiant unité | Strate | PSU | Probabilité degré 1 | Probabilité degré 2 | Autres degrés | Probabilité finale | Poids de base |
|---|---|---|---:|---:|---|---:|---:|
| | | | | | | | |

Contrôle : vérifier que la probabilité finale correspond au plan réellement exécuté et que le poids de base est son inverse.

## CAN-08-03 — Registre des statuts de terrain

| Identifiant | Statut final | Éligibilité | Réponse | Nombre de contacts | Motif de non-réponse / non-visite | Remplacement éventuel |
|---|---|---|---|---:|---|---|
| | | | | | | |

## CAN-08-04 — Matrice de non-réponse

| Groupe / classe | Unités sélectionnées admissibles | Répondants | Non-répondants | Taux de réponse | Facteur d’ajustement | Variables utilisées |
|---|---:|---:|---:|---:|---:|---|
| | | | | | | |

Préciser les règles de définition des unités admissibles et le traitement des cas d’éligibilité inconnue.

## CAN-08-05 — Registre des totaux auxiliaires

| Source | Producteur | Date de référence | Population couverte | Variable / catégorie | Niveau géographique | Total | Limites et compatibilité |
|---|---|---|---|---|---|---:|---|
| | | | | | | | |

Décision : utilisable / utilisable sous réserve / non utilisable, avec justification.

## CAN-08-06 — Journal de calage

| Version | Poids d’entrée | Variables de calage | Totaux de référence | Méthode | Contraintes | Convergence | Observations |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

## CAN-08-07 — Tableau de diagnostics des poids

| Indicateur | Poids de base | Après non-réponse | Après calage | Après éventuel trimming | Commentaire |
|---|---:|---:|---:|---:|---|
| Nombre d’unités | | | | | |
| Minimum | | | | | |
| 1er quartile | | | | | |
| Médiane | | | | | |
| Moyenne | | | | | |
| 3e quartile | | | | | |
| Maximum | | | | | |
| Écart-type | | | | | |
| Coefficient de variation | | | | | |
| Taille effective de Kish | | | | | |
| Effet de pondération de Kish | | | | | |
| Somme des poids | | | | | |

## CAN-08-08 — Fiche de décision sur le trimming

- Problème diagnostiqué :
- Domaine et unités concernés :
- Méthode et seuils envisagés :
- Justification statistique :
- Effet attendu sur la variance :
- Risque de biais :
- Effet sur les totaux de calage :
- Comparaison des estimations avant/après :
- Décision et approbateur :
- Date et version :

## CAN-08-09 — Fiche de validation finale

| Point de contrôle | Oui / Non / Sans objet | Preuve / commentaire |
|---|---|---|
| Plan de sondage vérifié | | |
| Probabilités d’inclusion contrôlées | | |
| Unités d’analyse définies | | |
| Non-réponse analysée | | |
| Ajustements justifiés | | |
| Totaux auxiliaires vérifiés | | |
| Calage diagnostiqué | | |
| Poids extrêmes examinés | | |
| Trimming justifié ou écarté | | |
| Poids finaux reproductibles | | |
| Métadonnées préparées | | |
| Fichier archivé et sécurisé | | |

## CAN-08-10 — Plan de documentation et métadonnées

| Élément | Information à publier ou documenter |
|---|---|
| Nom de la variable de poids | |
| Unité d’analyse | |
| Population et période de référence | |
| Plan de sondage | |
| Étapes de calcul | |
| Ajustement de non-réponse | |
| Sources et totaux de calage | |
| Trimming éventuel | |
| Strates et grappes pour variance | |
| Limites d’utilisation | |
| Version du fichier et date | |

## Règles communes

- Ne jamais remplacer les fichiers sources.
- Conserver les poids intermédiaires dans l’espace de travail sécurisé.
- Distinguer poids ménage et poids individuel.
- Ne pas arrondir les poids finaux pour leur donner une apparence plus simple.
- Ne pas diffuser des poids normalisés sans justification explicite et information claire sur les limites pour l’estimation des totaux.
- Toute correction manuelle doit être justifiée, approuvée et journalisée.
