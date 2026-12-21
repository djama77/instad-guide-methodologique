# Chapitre 5 — Exigences fonctionnelles proposées

**Statut :** spécifications fonctionnelles de travail. Elles ne constituent ni un logiciel existant ni une procédure institutionnelle adoptée.

## Objet
Décrire les fonctions minimales d'un outil ou dispositif de gestion du plan de sondage, désigné ici à titre de travail « INSTAD-SAMPLING ». L'outil doit assister les statisticiens, sans automatiser les décisions méthodologiques qui exigent un jugement professionnel.

## Exigences
| Code | Exigence | Critère d'acceptation |
|---|---|---|
| ECH-001 | Identifier l'enquête | Un dossier possède un code, un titre, une période, un responsable et un statut. |
| ECH-002 | Définir la population cible | Champ, exclusions, période et territoire sont documentés. |
| ECH-003 | Décrire les unités | Unités de chaque degré, d'observation et d'analyse sont distinguées. |
| ECH-004 | Documenter la base | Source, producteur, date, champ, version et droits d'accès sont enregistrés. |
| ECH-005 | Contrôler la couverture | Sous-couverture, surcouverture et limites sont consignées. |
| ECH-006 | Contrôler les identifiants | Unicité, format et valeurs manquantes sont testés. |
| ECH-007 | Gérer la géographie | Codes et rattachements géographiques sont contrôlés et versionnés. |
| ECH-008 | Définir les strates | Règles d'affectation et effectifs par strate sont conservés. |
| ECH-009 | Définir le premier degré | Unités primaires, méthode, MOS et paramètres sont enregistrés. |
| ECH-010 | Définir les degrés suivants | Listage, sélection conditionnelle et règles par degré sont documentés. |
| ECH-011 | Exécuter un tirage | Méthode, paramètres, code et résultat sont archivés. |
| ECH-012 | Calculer les probabilités | Probabilités conditionnelles et globales sont calculées et vérifiables. |
| ECH-013 | Calculer les poids initiaux | Le poids est l'inverse de la probabilité globale lorsque le plan le permet. |
| ECH-014 | Ajuster la non-réponse | Cellules, taux, hypothèses et facteurs sont documentés. |
| ECH-015 | Gérer le calage | Totaux, méthode, diagnostics et facteurs sont conservés. |
| ECH-016 | Tracer les remplacements | Un remplacement est lié à l'unité initiale, au motif et à l'autorisation. |
| ECH-017 | Reproduire le tirage | Données, versions logicielles, code et graine sont conservés. |
| ECH-018 | Exporter le fichier | Export contrôlé avec dictionnaire et droits d'accès. |
| ECH-019 | Gérer les versions | Toute modification est datée, attribuée et justifiée. |
| ECH-020 | Valider le dossier | Une liste de contrôles et une décision humaine sont enregistrées. |

## Règles transversales
1. Le système ne doit jamais inventer une probabilité ni un poids manquant.
2. Les probabilités doivent correspondre au mécanisme effectivement appliqué.
3. Un tirage PPS doit signaler les probabilités brutes supérieures ou égales à 1 et appliquer une méthode documentée de traitement des unités de certitude.
4. Les remplacements discrétionnaires par les enquêteurs sont interdits dans le protocole proposé.
5. Les données personnelles sont limitées au strict nécessaire et accessibles selon habilitation.
6. Toute sortie doit identifier l'enquête, la version de base, la date et l'auteur.

## Gouvernance et validation
Les exigences seront priorisées par les services compétents. Les rôles, habilitations, délais et signatures restent à définir par l'INSTAD. L'outil apporte une aide à la traçabilité ; la validation méthodologique demeure humaine.