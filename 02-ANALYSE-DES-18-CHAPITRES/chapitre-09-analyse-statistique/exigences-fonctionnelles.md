# Exigences fonctionnelles proposées — Analyse statistique

| ID | Exigence proposée | Critère de vérification |
|---|---|---|
| EF09-01 | Enregistrer les objectifs et questions analytiques | Questions reliées aux indicateurs |
| EF09-02 | Gérer un plan de tabulation versionné | Tableaux, ventilations et dénominateurs définis |
| EF09-03 | Associer les indicateurs à leurs métadonnées | Définition, unité, champ et période disponibles |
| EF09-04 | Contrôler le fichier analytique d’entrée | Version, identifiants et dictionnaire validés |
| EF09-05 | Identifier les poids adaptés à chaque unité | Poids ménage/individu clairement distingués |
| EF09-06 | Intégrer strates et PSU | Variables de plan disponibles et vérifiées |
| EF09-07 | Gérer les domaines d’estimation | Estimation de sous-population conforme au plan |
| EF09-08 | Calculer fréquences et proportions pondérées | Dénominateurs et poids documentés |
| EF09-09 | Calculer totaux, moyennes et ratios | Estimateur et unité explicités |
| EF09-10 | Estimer médianes et quantiles | Méthode et précision documentées |
| EF09-11 | Calculer erreurs-types et intervalles | Méthode de variance compatible au plan |
| EF09-12 | Calculer coefficients de variation | Formule et seuils d’alerte configurables |
| EF09-13 | Réaliser des tableaux de contingence | Effectifs, proportions et dénominateurs vérifiés |
| EF09-14 | Proposer des tests adaptés aux plans complexes | Test et hypothèses explicitement identifiés |
| EF09-15 | Estimer des modèles de régression d’enquête | Poids et structure de plan paramétrés |
| EF09-16 | Produire diagnostics de modèles | Résidus, colinéarité et observations influentes contrôlés |
| EF09-17 | Produire des tableaux standardisés | Titre, unités, notes et source obligatoires |
| EF09-18 | Générer des graphiques fondés sur les estimations | Pondération et incertitude prises en compte |
| EF09-19 | Signaler les estimations peu précises | Avertissement ou suppression selon règles validées |
| EF09-20 | Comparer les résultats entre enquêtes | Fiche de comparabilité et ruptures documentées |
| EF09-21 | Gérer les analyses exploratoires séparément | Statut exploratoire visible |
| EF09-22 | Archiver scripts et paramètres | Reproduction possible à version identique |
| EF09-23 | Gérer les accès aux données sensibles | Autorisations et journaux disponibles |
| EF09-24 | Générer un rapport méthodologique | Méthodes, précision, limites et versions incluses |
| EF09-25 | Tracer les corrections et validations | Historique des décisions et approbations |
| EF09-26 | Documenter les analyses de petits domaines | Hypothèses, données auxiliaires et validation archivées |

## Contrôles fonctionnels minimaux

- Bloquer ou signaler une analyse de population si le poids approprié est absent.
- Signaler l’absence des strates ou PSU lorsque le plan les requiert.
- Ne pas calculer des intervalles de confiance naïfs en prétendant qu’ils tiennent compte du plan complexe.
- Exiger la définition du dénominateur pour chaque proportion.
- Distinguer estimation, association et causalité.
- Ne pas présenter une analyse exploratoire comme un résultat confirmé.
- Toute suppression pour confidentialité ou faible précision doit être traçable.
- L’IA ne peut pas valider seule les résultats ou interprétations.
