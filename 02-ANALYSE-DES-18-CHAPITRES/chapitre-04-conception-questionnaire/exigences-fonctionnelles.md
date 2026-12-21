# Chapitre 4 — Exigences fonctionnelles pour la gestion des questionnaires

**Statut :** référentiel fonctionnel proposé, à valider et prioriser par l'INSTAD.

## 1. Objectif du système
Décrire les fonctions qu'un outil numérique de gestion des instruments d'enquête pourrait fournir, de la conception à l'archivage. Le système peut être intégré à une plateforme existante ou développé séparément ; le choix technique est hors du périmètre de ces exigences.

## 2. Règles de lecture
Priorité : **P1** indispensable à la maîtrise et à la qualité ; **P2** importante ; **P3** amélioration. Les exigences doivent être testées avec des scénarios d'acceptation. Les exigences de sécurité et de confidentialité doivent être complétées par une analyse de risques.

## 3. Exigences
| ID | Exigence | Priorité | Critère d'acceptation |
|---|---|---|---|
| QST-001 | Le système doit créer une fiche d'identification pour chaque opération et instrument. | P1 | Un instrument possède un identifiant, un propriétaire, une date et un statut. |
| QST-002 | Il doit enregistrer les besoins, objectifs et utilisateurs visés. | P1 | Les champs sont consultables et exportables. |
| QST-003 | Il doit relier objectifs, indicateurs, variables et questions. | P1 | Chaque lien est visible dans une matrice de traçabilité. |
| QST-004 | Il doit gérer les modules et questions avec des identifiants stables. | P1 | Les identifiants restent traçables entre versions. |
| QST-005 | Il doit enregistrer les formulations, instructions et modalités de réponse. | P1 | Chaque question dispose des métadonnées requises. |
| QST-006 | Il doit gérer filtres, sauts, répétitions et règles de cohérence. | P1 | Les règles peuvent être examinées et testées. |
| QST-007 | Il doit maintenir un dictionnaire de variables lié au questionnaire. | P1 | Noms, définitions, types, unités et codes sont exportables. |
| QST-008 | Il doit gérer plusieurs langues et versions linguistiques. | P1 | Chaque langue est liée à une version source et à un statut. |
| QST-009 | Il doit conserver le glossaire et les décisions d'arbitrage linguistique. | P2 | Les termes et décisions sont historisés. |
| QST-010 | Il doit gérer les commentaires de revue et les réponses apportées. | P2 | Chaque commentaire a un auteur, une date et un statut. |
| QST-011 | Il doit conserver les versions successives du questionnaire. | P1 | Les versions antérieures restent consultables. |
| QST-012 | Il doit afficher un comparatif des changements entre versions. | P2 | Les changements de texte, code, filtre et modalité sont identifiés. |
| QST-013 | Il doit gérer les statuts brouillon, en revue, à corriger, validé et retiré. | P1 | Les transitions sont contrôlées par rôle. |
| QST-014 | Il doit enregistrer les validations et réserves. | P1 | Date, auteur, décision et référence sont conservés. |
| QST-015 | Il doit gérer les pièces de prétest et rapports de tests. | P1 | Les preuves sont rattachées à la version testée. |
| QST-016 | Il doit enregistrer les cas de test et résultats observés. | P1 | Un test possède résultat attendu, observé et statut. |
| QST-017 | Il doit enregistrer et suivre les anomalies. | P1 | Chaque anomalie possède gravité, responsable, statut et historique. |
| QST-018 | Il doit gérer les versions des formulaires électroniques et leurs exports. | P1 | Une version déployée est reliée à sa version maître. |
| QST-019 | Il doit contrôler les droits d'accès selon les rôles autorisés. | P1 | Les actions interdites sont refusées et journalisées. |
| QST-020 | Il doit conserver un journal des actions et modifications. | P1 | L'auteur, la date et la nature de l'action sont consultables. |
| QST-021 | Il doit empêcher l'écrasement silencieux d'une version validée. | P1 | Une nouvelle version est créée lors d'une modification. |
| QST-022 | Il doit permettre l'export des métadonnées et documents dans des formats documentés. | P2 | Un export vérifié est disponible. |
| QST-023 | Il doit permettre de rattacher un instrument aux opérations et équipes concernées. | P2 | Les relations sont consultables. |
| QST-024 | Il doit produire un tableau de bord de l'état d'avancement et des réserves. | P2 | Les statuts et indicateurs sont calculés à partir des données enregistrées. |
| QST-025 | Il doit signaler les incohérences entre questionnaire, dictionnaire et formulaire numérique. | P2 | Les écarts détectés sont présentés pour revue humaine. |
| QST-026 | Il peut proposer une assistance IA à la reformulation, traduction ou génération de tests. | P3 | Toute proposition est marquée comme suggestion et nécessite validation humaine. |
| QST-027 | Il doit empêcher l'IA de publier ou déployer seule une modification. | P1 | Aucun déploiement IA sans validation autorisée et journalisée. |
| QST-028 | Il doit permettre l'archivage et le retrait contrôlé des instruments. | P1 | L'état archivé est conservé et les versions restent traçables. |

## 4. Exigences non fonctionnelles à préciser
| Domaine | Exigence attendue |
|---|---|
| Sécurité | Authentification, autorisations, journalisation et protection des échanges |
| Confidentialité | Minimisation des données, accès limité et traitement des incidents |
| Disponibilité | Objectifs de disponibilité à définir selon le contexte opérationnel |
| Interopérabilité | Formats d'échange documentés et identifiants stables |
| Performance | Temps de réponse à fixer après estimation des volumes |
| Maintenabilité | Documentation, gestion des versions et tests de régression |
| Accessibilité | Interface adaptée aux utilisateurs et appareils retenus |
| Résilience | Sauvegarde, restauration et fonctionnement dégradé à définir |

## 5. Profils fonctionnels indicatifs
- Concepteur / rédacteur : prépare et modifie les brouillons.
- Statisticien thématique : valide le contenu métier dans son périmètre.
- Méthodologue : examine la qualité de mesure.
- Traducteur / réviseur : prépare et révise les versions linguistiques.
- Développeur / administrateur : configure les formulaires et l'environnement.
- Validateur habilité : prend les décisions selon les délégations.
- Lecteur / auditeur : consulte les éléments autorisés.

Ces profils sont conceptuels et doivent être alignés sur les fonctions réellement autorisées par l'INSTAD.

## 6. Scénarios d'acceptation prioritaires
1. Créer un questionnaire et relier chaque question à une variable.
2. Modifier une question et obtenir une nouvelle version avec historique.
3. Ajouter une langue et enregistrer un arbitrage.
4. rattacher un prétest et ses observations à une version précise.
5. exécuter un cas de test et ouvrir une anomalie.
6. empêcher le déploiement tant qu'une anomalie critique est ouverte.
7. enregistrer une validation et identifier la version autorisée.
8. démontrer qu'une suggestion IA ne peut pas modifier directement la version validée.

## 7. Gouvernance
Le présent référentiel n'impose ni logiciel, ni architecture, ni organigramme. Les exigences doivent faire l'objet d'une priorisation, d'une étude de faisabilité, d'une analyse de sécurité et d'une validation institutionnelle avant développement.
