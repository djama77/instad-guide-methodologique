# Adaptation proposée au contexte djiboutien — Chapitre 9

## 1. Finalité

Ce document propose un cadre d’analyse pour les enquêtes auprès des ménages et des individus conduites dans le système statistique national de Djibouti. Il doit être adapté à chaque opération et ne présume pas que toutes les bases, variables auxiliaires ou tailles d’échantillon permettent toutes les analyses.

## 2. Préparer l’analyse dès la conception

Pour chaque enquête, élaborer une matrice reliant :
- objectif et question de politique publique ;
- indicateur et définition ;
- population et unité d’analyse ;
- variables et questions nécessaires ;
- période de référence ;
- désagrégations prévues ;
- méthode d’estimation ;
- mesure de précision attendue ;
- produit statistique et calendrier.

Cette matrice doit être examinée avant la finalisation du questionnaire. Les indicateurs prioritaires du PND ADEEG, des stratégies sectorielles et des engagements internationaux peuvent être pris en compte lorsque leur définition est compatible avec l’enquête et la population cible.

## 3. Analyses nationales et régionales

Les résultats nationaux et les résultats par région, district ou milieu de résidence doivent respecter les domaines d’estimation prévus par le plan. Pour Ali Sabieh, Dikhil et les autres régions, la publication d’un indicateur doit dépendre du nombre de grappes, des effectifs, des poids et de la précision, pas seulement du nombre de questionnaires collectés.

Lorsque le plan n’a pas été conçu pour fournir une précision suffisante au niveau régional, il faut signaler cette limite. Une estimation sur petit domaine peut être étudiée, mais elle exige une méthode spécialisée, des variables auxiliaires fiables et une validation indépendante.

## 4. Prise en compte des poids et du plan

Le fichier analytique doit comporter, lorsque pertinent, le poids final de chaque unité, la strate, l’unité primaire et les autres informations requises par le logiciel. Les poids ménage et individu doivent être différenciés. Les analyses de sous-populations doivent utiliser une méthode de domaine compatible avec le logiciel et le plan.

L’équipe doit vérifier que le logiciel choisi sait traiter les poids, strates, grappes, corrections de population finie et méthodes de variance nécessaires. Les résultats produits par une procédure naïve ne doivent pas être substitués aux résultats d’enquête complexe.

## 5. Choix des outils

R, Stata ou un autre logiciel spécialisé peuvent être utilisés si les procédures sont maîtrisées, documentées et reproductibles. Le choix doit considérer les licences, la disponibilité des compétences, la maintenance, la traçabilité, les formats de données et la possibilité de reproduire les résultats. Excel peut servir à la présentation ou à des contrôles simples, mais ne doit pas être le seul outil pour les analyses complexes de variance d’enquête.

Les scripts doivent être commentés et versionnés. Les fichiers sources doivent rester intacts ; les jeux analytiques sont produits dans un espace contrôlé.

## 6. Indicateurs et désagrégations

Les ventilations par sexe, âge, région, milieu, niveau d’instruction, situation d’activité ou niveau de vie doivent être déterminées selon les objectifs et la qualité des variables. Les catégories doivent être suffisamment définies et comparables dans le temps.

Avant de produire une désagrégation, vérifier l’effectif non pondéré, le nombre de PSU, l’erreur-type, l’intervalle de confiance, le coefficient de variation et le risque de divulgation. Ne pas publier des résultats précis en apparence lorsque la base statistique ne les soutient pas.

## 7. Comparabilité temporelle et inter-enquêtes

Pour comparer deux enquêtes, établir une fiche de comparabilité qui vérifie :
- population cible et champ géographique ;
- période et saison de collecte ;
- questionnaire et définition des variables ;
- plan de sondage et méthodes de pondération ;
- mode de collecte et taux de réponse ;
- traitement des valeurs manquantes et imputations ;
- méthodes d’estimation et mesures de précision.

Une différence entre deux estimations n’est pas automatiquement une évolution réelle. Elle peut provenir d’un changement de définition, de couverture, de questionnaire, de plan ou de méthode.

## 8. Données administratives, géographiques et appariement

L’intégration de données administratives ou géographiques doit être précédée d’une analyse de couverture, d’actualité, de définition, de qualité et de base juridique d’accès. Les opérations d’appariement doivent appliquer des règles de sécurité et de confidentialité, et documenter les taux et erreurs de liaison.

Les données liées ne doivent pas être considérées comme exhaustives ou parfaitement exactes par défaut. Les biais d’appariement et les populations absentes des registres doivent être évalués.

## 9. Publication et communication

Les tableaux et graphiques doivent indiquer la source, la période, la population, l’unité, les définitions et, si nécessaire, les limites de précision. Les résultats sensibles ou peu fiables doivent être signalés ou supprimés selon une règle documentée. Les notes méthodologiques doivent expliquer les poids, le plan, les calculs et les éventuelles ruptures de série.

## 10. Gouvernance proposée

Chaque enquête devrait identifier :
- un responsable scientifique de l’analyse ;
- un statisticien responsable des estimations et de la variance ;
- un responsable des données et de la reproductibilité ;
- un relecteur méthodologique ;
- une autorité de validation des produits.

L’IA peut aider à générer du code, commenter des résultats ou détecter des incohérences, mais toute formule, interprétation, classification ou conclusion doit être vérifiée par un statisticien. Aucune donnée confidentielle ne doit être envoyée à un service externe sans autorisation et cadre de sécurité approprié.

**Statut :** propositions à examiner et adapter par l’INSTAD ; elles ne constituent pas une procédure officiellement adoptée.
