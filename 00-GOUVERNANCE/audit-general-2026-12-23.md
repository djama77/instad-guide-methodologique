# Audit général de cohérence documentaire du référentiel INSTAD

**Date de l'état examiné :** 23 décembre 2026  
**Branche examinée :** `main`  
**Commit de référence :** `219e0dd2b43a37a0524da1cdba606919fd63a1ae`  
**Nature :** audit documentaire et structurel initial — ne constitue ni une expertise exhaustive de chaque formule, ni une validation institutionnelle.

## 1. Périmètre et méthode

L'examen a porté sur :
- l'arborescence Git et la présence des dossiers des chapitres 0 à 17 ;
- le README général et le registre d'avancement ;
- les dossiers de gouvernance, de procédures, de canevas et de références ;
- l'état des Pull Requests et des contrôles GitHub Actions ;
- la cohérence entre les statuts annoncés et les contenus réellement présents dans `main`.

Le manuel ONU comprend 18 chapitres numérotés de 0 à 17. Le chapitre 6 est conservé dans le dossier autonome `06-COLLECTE-DES-DONNEES/`, et non dans le répertoire commun des chapitres. Le chapitre 7 est préparé dans la PR n°13 mais n'est pas encore intégré à `main`.

## 2. Constat général

Le dépôt possède une structure documentaire cohérente dans son principe : gouvernance, références, analyses, procédures, canevas et collecte. Les chapitres 0 à 6 et 8 à 17 sont repérables dans `main`. Le chapitre 7 demeure dans une Pull Request ouverte.

Le niveau de complétude est toutefois hétérogène. La présence d'un dossier, d'une procédure ou d'un README ne prouve pas que le contenu a été relu, testé ou validé. Les chapitres 1 et 3 sont particulièrement partiels dans l'arborescence actuelle. Les chapitres 8 à 17 disposent de dossiers d'analyse, d'exigences et d'indicateurs, ainsi que de procédures et de README de canevas dans des répertoires transversaux ; la présence d'un README de canevas ne signifie pas que chaque modèle opérationnel est déjà décliné.

## 3. Anomalies et risques prioritaires

### A1 — Statuts obsolètes dans les documents de pilotage
**Priorité : critique pour la fiabilité du suivi.**

Le README général et le registre d'avancement n'étaient pas synchronisés avec les fusions récentes :
- chapitre 0 : PR n°26 fusionnée ;
- chapitre 15 : PR n°23 fusionnée ;
- chapitre 16 : PR n°24 fusionnée ;
- chapitre 17 : PR n°25 fusionnée.

Le registre contenait également une ancienne date et un ancien commit de référence. Les tableaux ont été actualisés dans la présente proposition de correction.

### A2 — Chapitre 7 absent de main
**Priorité : élevée.**

Le dossier du chapitre 7, sa procédure et ses canevas sont préparés dans la PR n°13. Cette PR est encore ouverte et non fusionnée. Les liens du README vers ce dossier ne doivent donc pas être compris comme preuve de présence dans `main`. La revue méthodologique et la décision de fusion restent à effectuer.

### A3 — Références internationales : PR n°12 en attente
**Priorité : élevée.**

La bibliothèque et le catalogue général sont proposés dans la PR n°12, qui reste ouverte. Le répertoire de références présent dans `main` contient actuellement le dossier du manuel ONU 2026. La revue doit vérifier l'exactitude des titres, dates, versions, DOI, liens officiels, statut des références et droits de réutilisation. Une référence signalée comme à vérifier ne doit pas être présentée comme validée.

### A4 — Complétude inégale des chapitres
**Priorité : élevée.**

- Chapitre 1 : deux fichiers identifiés (analyse détaillée et exigences fonctionnelles).
- Chapitre 3 : trois fichiers identifiés (analyse, exigences et modèles opérationnels).
- Chapitre 7 : dossier hors de `main`, en attente de la PR n°13.
- Chapitres 8 à 17 : dossiers de cinq fichiers dans le répertoire d'analyse ; procédures séparées disponibles, mais les canevas sont souvent regroupés dans des README transversaux.

Il faut établir une matrice unique des livrables attendus par chapitre : analyse source, adaptation Djibouti, exigences, indicateurs, correspondance GSBPM si pertinente, procédure, modèles, références et revue.

### A5 — Hétérogénéité de l'organisation documentaire
**Priorité : moyenne.**

Le chapitre 6 est autonome dans `06-COLLECTE-DES-DONNEES/`, tandis que les autres chapitres sont classés dans `02-ANALYSE-DES-18-CHAPITRES/`. Cette organisation peut être conservée pour éviter les ruptures de liens, mais elle doit être explicitée dans un index unique et appliquée de façon constante.

### A6 — Contrôle automatisé limité
**Priorité : élevée.**

Le workflow GitHub Actions vérifie les liens Markdown. Son succès ne contrôle pas la fidélité au manuel ONU, les calculs statistiques, la validité des seuils, les définitions, la conformité juridique, la confidentialité ou la qualité des procédures. Des contrôles complémentaires relèvent de la revue documentaire : cohérence des concepts, exactitude des références, définitions, unités, dénominateurs, liens internes, identifiants des procédures et modèles, cohérence des statuts et relecture humaine. Le présent audit ne crée pas de programme de tests informatiques.

## 4. Éléments positifs

- La gouvernance distingue clairement référence internationale, adaptation nationale et proposition opérationnelle.
- Le dépôt rappelle que la fusion GitHub ne vaut pas validation institutionnelle.
- Le champ du manuel est correctement limité principalement aux enquêtes auprès des ménages et des individus.
- Les précautions de confidentialité et de sécurité sont explicitement présentes dans plusieurs dossiers.
- Les contrôles de liens Markdown sont exécutés sur les Pull Requests et les mises à jour de `main`.

## 5. Plan de correction recommandé

| Ordre | Action | Résultat attendu |
|---:|---|---|
| 1 | Finaliser la revue et statuer sur la PR n°13 (chapitre 7) | Chapitre 7 présent dans main ou statut de report explicite |
| 2 | Examiner la PR n°12 (bibliothèque de références) | Catalogue vérifié, sources traçables et références incertaines signalées |
| 3 | Compléter les chapitres 1 et 3 | Dossiers homogènes et livrables manquants identifiés |
| 4 | Construire une matrice de complétude 0–17 | Vue consolidée des livrables par chapitre |
| 5 | Faire une revue méthodologique transversale | Définitions, formules, dénominateurs et seuils cohérents |
| 6 | Vérifier les procédures et canevas | Identifiants, rôles, validations, confidentialité et archivage harmonisés |
| 7 | Renforcer les contrôles automatisés | Contrôles documentaires reproductibles et rapports d'anomalies |

## 6. Limites et décisions réservées

Cet audit initial est principalement structurel et documentaire. Il ne certifie pas l'exactitude de toutes les méthodes, formules, références ni procédures de chaque chapitre. Une deuxième phase devra examiner les contenus complets chapitre par chapitre et confronter les recommandations aux textes nationaux et aux capacités réelles de l'INSTAD.

Aucune proposition de ce dépôt ne devient une procédure officielle sans validation formelle par l'autorité compétente. La présente correction du suivi documentaire ne vaut pas validation institutionnelle.


## 7. Revue approfondie — chapitres 0 à 6

La revue ci-dessous confronte l'architecture et les contenus déposés au plan officiel du manuel ONU (chapitres 0 à 6). Elle constitue une revue documentaire ciblée, non une certification de chaque calcul ou de chaque référence externe.

### Chapitre 0 — Introduction
**Appréciation : satisfaisant sur le fond introductif.**
- Le dossier couvre le but, le public, les caractéristiques, la structure et l'articulation avec le GSBPM.
- L'adaptation nationale rappelle correctement le périmètre limité aux enquêtes ménages et individus, la nécessité de références complémentaires et la distinction entre proposition et règle adoptée.
- À améliorer : transformer les principes transversaux en renvois explicites vers les chapitres techniques concernés ; éviter de dupliquer les mêmes prescriptions dans plusieurs dossiers.

### Chapitre 1 — Paysage des enquêtes
**Appréciation : contenu largement aligné, mais présentation à harmoniser.**
- Les neuf thèmes du plan officiel sont repérables : principes, qualité, probabiliste/non probabiliste, modes, inclusion, charge, paradata/métadonnées, communication et interopérabilité.
- L'analyse contient une adaptation Djibouti et des modules fonctionnels, mais le titre du fichier est en anglais alors que le contenu est en français.
- Le dossier est structurellement plus léger que les chapitres suivants : pas de README ni de fichiers autonomes d'adaptation, d'indicateurs ou de références. Cela ne signifie pas que les thèmes sont absents du texte ; ils ne sont simplement pas livrés sous forme de documents séparés.
- À améliorer : harmoniser le titre en français, ajouter un README d'orientation et distinguer clairement les exigences du manuel des modules logiciels proposés.

### Chapitre 2 — Évaluation des besoins et lancement
**Appréciation : dossier relativement complet et bien structuré.**
- Les sept sections officielles sont couvertes, y compris les huit critères de décision, les prochaines étapes et les études de cas.
- Les indicateurs précisent définitions, dénominateurs, sources et périodicités ; les cibles sont laissées à une décision institutionnelle, ce qui est prudent.
- Les propositions d'assistance par IA sont des extensions nationales/numériques, et non des prescriptions du manuel. Cette séparation doit rester visible dans tout futur développement.
- À améliorer : ajouter un contrôle systématique de traçabilité des études de cas (source, date, lien, page) et vérifier que chaque décision de poursuivre, reporter ou refuser conserve une justification.

### Chapitre 3 — Gestion des enquêtes
**Appréciation : couverture substantielle, mais livrables documentaires à harmoniser.**
- Les huit sections du manuel sont présentes, de la définition de la gestion à la clôture du projet.
- L'analyse traite de la gouvernance, des fonctions, du calendrier, du budget, des risques, des tests, du suivi, des incidents et de l'archivage.
- Des modèles opérationnels (RACI, risques, incidents, fiche test, clôture et rapports) sont présents.
- Le titre « INSTAD-SURVEY-AI » et l'architecture d'assistance IA constituent un choix de conception du dépôt, pas un élément normatif du manuel ONU. Il faut préserver cette distinction et ne pas laisser entendre qu'un système de ce nom est déjà adopté ou déployé.
- À améliorer : créer un README, une fiche d'adaptation nationale autonome et un tableau d'indicateurs autonome ; vérifier les rôles proposés contre l'organigramme et les délégations en vigueur avant tout usage.

### Chapitre 4 — Conception des questionnaires
**Appréciation : dossier robuste et assez complet.**
- Les sections 4.1 à 4.10 sont identifiées, notamment le contenu, le papier, l'électronique, la traduction, les tests, le choix du mode, la programmation et les ressources.
- Les modèles du chapitre 4 sont référencés dans l'analyse ; le dispositif couvre la traçabilité des versions et les tests.
- Les références complémentaires (TRAPD, entretiens cognitifs, MICS, etc.) doivent être vérifiées dans une bibliographie avec références complètes et liens stables.
- À améliorer : s'assurer que chaque traduction et adaptation linguistique conserve un glossaire, une décision d'arbitrage et une preuve de test cognitif/prétest lorsque ces étapes sont requises.

### Chapitre 5 — Bases de sondage et échantillonnage
**Appréciation : bonne couverture des concepts fondamentaux ; l'exemple national fictif doit rester strictement pédagogique.**
- L'analyse couvre population cible, base, unités, probabilités, erreurs de couverture, bases aréolaires et multiples, tirages simples, systématiques, stratifiés, en grappes, à plusieurs degrés, PPS, phases, taille, DEFF et reproductibilité.
- L'exemple de plan d'enquête est explicitement déclaré fictif. Les calculs de probabilités et poids présentés pour des zones de tailles égales sont cohérents avec les hypothèses pédagogiques affichées.
- Le code PPS doit néanmoins être testé sur un environnement R documenté, notamment avec les cas de certitude et les probabilités de premier degré ; la formule simple ne s'applique pas sans adaptation lorsque des probabilités dépassent 1.
- À améliorer : compléter l'exemple par un calcul de précision fondé sur un indicateur principal, un DEFF justifié et des domaines prioritaires. Sans ces éléments, la taille 1 440 ne doit pas être lue comme une recommandation nationale.

### Chapitre 6 — Collecte des données
**Appréciation : dossier opérationnel étoffé.**
- Les sections 6.1 à 6.11 sont couvertes dans l'analyse : planification, équipes, formation, publicité, mise en œuvre, suivi de production, contrôle qualité, crise, approches émergentes et ressources.
- L'adaptation Djibouti prend en compte les déplacements, les langues, la connectivité, la logistique, les incidents et les responsabilités territoriales sans attribuer automatiquement des pouvoirs aux bureaux régionaux.
- Neuf procédures et un recueil de modèles sont présents.
- À améliorer : vérifier que les seuils de suivi, les taux de contrôle et les règles de revisite ne sont pas présentés comme universels ; documenter leur justification et les adapter à chaque enquête.

## 8. Synthèse de la revue des chapitres 0 à 6

| Chapitre | Niveau documentaire observé | Correction prioritaire |
|---|---|---|
| 0 | Satisfaisant | Renvois transversaux et réduction des répétitions |
| 1 | Contenu présent, structure légère | README, titre français, livrables autonomes |
| 2 | Relativement complet | Traçabilité des études de cas et décisions |
| 3 | Contenu riche, structure incomplète | README, adaptation et indicateurs autonomes ; statut IA |
| 4 | Robuste | Bibliographie complète et traçabilité linguistique |
| 5 | Bon socle méthodologique | Tests du code PPS et dimensionnement de précision |
| 6 | Opérationnel et détaillé | Justification des seuils et contrôles adaptés aux opérations |

## 9. Décisions de revue proposées

1. Ne pas réécrire les chapitres 0, 2, 4 et 6 sans observation précise : leur architecture est déjà exploitable.
2. Prioriser l'harmonisation documentaire des chapitres 1 et 3.
3. Tester le code et les exemples du chapitre 5 avec des données synthétiques reproductibles, sans transformer les valeurs fictives en paramètres nationaux.
4. Organiser une revue croisée des indicateurs et procédures des chapitres 2 à 6 afin d'éviter les seuils génériques et les responsabilités non fondées.
5. Conserver toutes les propositions comme projets de travail jusqu'à validation formelle.



## 10. Revue approfondie — chapitres 8 à 17

La revue examine les analyses détaillées des dix chapitres, leur architecture, les principaux points de vigilance et les implications pour une adaptation djiboutienne. Elle ne remplace pas la vérification ligne par ligne de chaque formule, indicateur ou référence bibliographique.

### Chapitre 8 — Pondération
**Appréciation : bon socle méthodologique.**
- Le dossier couvre le poids de base, l'éligibilité inconnue, la non-réponse totale, le calage, les poids extrêmes, les diagnostics, les panels et les échantillons combinés.
- Point de vigilance : la section sur les échantillons non probabilistes doit éviter de laisser croire que la pondération ou le calage suffisent à rendre une sélection non probabiliste représentative. Toute estimation exige des hypothèses explicites et une validation spécifique.
- Correction recommandée : ajouter une fiche de décision qui distingue poids de base, ajustements de non-réponse, calage, troncature éventuelle et estimation de variance ; documenter les effets de chaque étape sur les estimations et les erreurs-types.

### Chapitre 9 — Analyse statistique
**Appréciation : couverture technique étendue.**
- Le dossier aborde plan d'analyse, estimation pondérée, variance, domaines, descriptif, pauvreté/inégalités, associations, modèles et visualisation.
- Point de vigilance : les résultats doivent toujours préciser population, unité d'analyse, dénominateur, poids, plan de sondage, estimateur et incertitude. Les comparaisons de modèles pondérés ne dispensent pas de tenir compte de la stratification et des grappes.
- Correction recommandée : joindre des exemples reproductibles (R et/ou Stata) avec données synthétiques, sorties de variance, intervalles de confiance et contrôle de cohérence entre estimateurs.

### Chapitre 10 — Diffusion
**Appréciation : principes de diffusion bien couverts.**
- Les produits, la communication, l'engagement des utilisateurs, les microdonnées et le suivi d'utilisation sont pris en compte.
- Point de vigilance : les tableaux dynamiques, cartes, microdonnées et croisements personnalisés peuvent permettre une ré-identification, même sans identifiant direct.
- Correction recommandée : intégrer une grille de contrôle de divulgation statistique avant toute publication, y compris les risques d'attaque par différenciation, recoupement et répétition de requêtes ; définir les responsabilités d'autorisation de publication.

### Chapitre 11 — Mesure de l'éducation
**Appréciation : bonne couverture des mesures fondamentales et avancées.**
- Le dossier traite fréquentation, niveau atteint, diplômes, types d'établissements, petite enfance, formation non formelle, compétences, dépenses et intégration aux données administratives.
- Point de vigilance : ne pas assimiler fréquentation, achèvement, acquisition de compétences et qualité des apprentissages. Les compétences nécessitent des instruments adaptés et validés ; les classifications nationales doivent être documentées et reliées à la CITE/ISCED sans remplacement mécanique.
- Correction recommandée : créer une table de correspondance entre concepts, questions, périodes de référence, classifications nationales et indicateurs internationaux ; documenter les limites des déclarations par procuration.

### Chapitre 12 — Gouvernance et victimisation criminelle
**Appréciation : précautions éthiques et méthodologiques bien visibles.**
- Le dossier distingue sources administratives et enquêtes, données objectives et subjectives, et couvre conception, échantillonnage, collecte et diffusion.
- Point de vigilance : les questions de corruption, justice, confiance et victimisation ne sont pas interchangeables ; un module général ne remplace pas une enquête spécialisée sur les violences. Les protocoles de sécurité, confidentialité et gestion de détresse doivent être spécifiques au sujet.
- Correction recommandée : établir une matrice « thème / standard / mode / conditions de confidentialité / formation / règle d'interruption / décision de diffusion » ; ne pas lancer de module sensible sans autorisation et protocole opérationnel vérifié.

### Chapitre 13 — Mesure du travail
**Appréciation : bon alignement conceptuel avec les normes internationales.**
- Le dossier couvre les résolutions ICLS, l'emploi, la main-d'œuvre, la sous-utilisation, les formes de travail, la saisonnalité, la rotation et l'usage complémentaire des sources administratives.
- Point de vigilance : les ruptures de séries résultant de changements de normes doivent être expliquées et quantifiées lorsque possible. Les données administratives ne doivent pas être assimilées automatiquement à la mesure de l'emploi au sens statistique.
- Correction recommandée : documenter la version des normes ICLS appliquées à chaque enquête, les concepts et filtres, les changements de questionnaire, les séries rétropolées et les limites de comparabilité.

### Chapitre 14 — Mesure du patrimoine
**Appréciation : traitement conceptuel prudent.**
- Le patrimoine net, les catégories d'actifs, les stratégies de valorisation, les valeurs extrêmes, les imputations et la sensibilité sont couverts.
- Point de vigilance : distinguer clairement patrimoine brut et patrimoine net, propriété juridique et contrôle économique, valeur déclarée et valeur estimée. Les biens atypiques et les actifs difficiles à valoriser nécessitent des règles documentées.
- Correction recommandée : adopter une nomenclature des actifs et passifs, une date de référence, des règles de valorisation et des analyses de sensibilité ; ne pas assimiler un indice d'actifs à une mesure monétaire du patrimoine net.

### Chapitre 15 — Perspective de genre
**Appréciation : approche transversale correctement posée.**
- Le dossier couvre le cycle complet, de la planification à la diffusion, et rappelle les enjeux de sécurité, de confidentialité, de pondération et de biais de mesure.
- Point de vigilance : une ventilation par sexe n'est pas à elle seule une analyse de genre. Les concepts et variables doivent être définis selon le cadre statistique et juridique national, sans présumer de catégories non mesurées.
- Correction recommandée : introduire une liste de contrôle transversale applicable à chaque enquête et chaque phase, y compris les biais de proxy, la propriété des actifs, le travail non rémunéré, la prise de décision et la sécurité des répondants.

### Chapitre 16 — Enquêtes auprès des personnes déplacées de force
**Appréciation : bonnes précautions de définition et d'échantillonnage.**
- Le dossier distingue réfugiés, personnes déplacées internes, ménages mixtes et lieux de résidence ; il traite les populations hors sites et la pondération.
- Point de vigilance : le statut de déplacement ne doit pas être déduit du lieu de résidence, du statut du chef de ménage ou d'une question migratoire unique. Les enquêtes statistiques doivent rester distinctes des opérations d'enregistrement, d'assistance et de protection.
- Correction recommandée : définir précisément la population cible et la période, documenter les cadres de sondage multiples, protéger les identifiants et ne procéder à aucun partage de données individuelles sans base juridique et garanties appropriées.

### Chapitre 17 — Enquêtes dans les petits États insulaires en développement (SIDS)
**Appréciation : adaptation contextuelle prudente à maintenir.**
- Le dossier couvre continuité, saisonnalité, coopération, logistique, connectivité, climat, couverture et diffusion.
- Point de vigilance majeur : Djibouti n'est pas un petit État insulaire en développement. Les recommandations propres aux SIDS ne doivent donc pas être présentées comme des caractéristiques nationales djiboutiennes.
- Correction recommandée : limiter le transfert aux pratiques réellement pertinentes pour les zones éloignées, la logistique, la continuité des opérations et la résilience ; expliciter les limites de transposition et ne pas importer les hypothèses insulaires.

## 11. Constats transversaux sur les chapitres 8 à 17

1. **Traçabilité des estimations :** chaque indicateur publié doit être rattaché à une population, une unité, un dénominateur, une période, une méthode d'estimation, un poids et une mesure d'incertitude.
2. **Confidentialité :** la protection doit couvrir la collecte, le traitement, les tableaux, les cartes, les microdonnées et les outils interactifs.
3. **Sources administratives :** elles complètent les enquêtes, mais leurs définitions, couvertures, incitations et unités statistiques doivent être comparées avant intégration.
4. **Comparabilité temporelle :** les changements de normes, de concepts, de questionnaire et de méthode doivent être documentés ; les ruptures ne doivent pas être masquées.
5. **Adaptation nationale :** chaque proposition doit être étiquetée comme référence ONU, adaptation proposée pour Djibouti ou procédure soumise à validation.
6. **Références :** les versions des normes (ICLS, ISCED/CITE, classifications et guides) doivent être citées avec titre, année, organisme, lien et date de consultation.

## 12. Synthèse de la revue des chapitres 0 à 17

La revue documentaire fait ressortir trois groupes :
- **Dossiers à compléter ou harmoniser en priorité :** chapitres 1 et 3, puis chapitre 7 après intégration et revue de sa PR.
- **Dossiers techniquement riches nécessitant des tests ou contrôles ciblés :** chapitres 5, 8, 9, 10, 12, 13 et 14.
- **Dossiers thématiques à encadrer par des protocoles spécifiques :** chapitres 11, 15, 16 et 17.

Cette classification porte sur la maturité documentaire et les risques à vérifier ; elle ne constitue pas une note de qualité scientifique certifiée.

## 13. Priorités finales proposées

| Priorité | Action transversale | Livrable |
|---|---|---|
| P1 | Harmonisation des indicateurs | Dictionnaire méthodologique harmonisé |
| P1 | Clarification des règles de confidentialité | Recommandations documentées dans les chapitres concernés |
| P1 | Vérification des poids et variances | Jeux de tests reproductibles |
| P1 | Protocoles thématiques sensibles | Fiches sécurité et confidentialité |
| P2 | Harmonisation des classifications | Tables de correspondance |
| P2 | Documentation des ruptures de séries | Notes de comparabilité |
| P2 | Distinction ONU / adaptation / procédure INSTAD | Étiquetage uniforme des recommandations |
| P2 | Vérification bibliographique | Registre de références vérifiées |

## 14. Conclusion de l'audit documentaire

Le référentiel présente une couverture large des sujets du manuel ONU 2026 et plusieurs précautions méthodologiques importantes. Les principales fragilités restantes concernent moins l'absence de thèmes que la démonstration de la qualité documentaire : traçabilité des indicateurs, clarté des règles de confidentialité, vérification des normes, cohérence des définitions et harmonisation des livrables.

La phase suivante doit rester une **revue documentaire et méthodologique du guide** : compléter les chapitres 1 et 3, examiner les références de la PR n°12, résoudre les observations de la PR n°13, harmoniser les renvois et vérifier les définitions et formules dans leur contexte rédactionnel. Aucun lot logiciel, jeu de données de test ou script R/STATA ne fait partie du périmètre de ce projet. Les recommandations du présent audit restent des propositions de travail ; leur adoption relève de l'INSTAD.


## 15. État des Pull Requests au moment de la reprise de l'audit

- **PR n°12 — Références internationales :** ouverte, non fusionnée et fusionnable. La bibliothèque proposée doit être relue source par source avant toute intégration.
- **PR n°13 — Chapitre 7 :** ouverte, non fusionnée et signalée non fusionnable par GitHub lors du contrôle. Les conflits ou incompatibilités de branche doivent être examinés avant de décider de son intégration.
- **PR n°23 — Chapitre 15 :** fusionnée.
- **PR n°27 — Audit général :** ouverte, non fusionnée ; elle porte le présent audit et les mises à jour du suivi.
- **PR n°28 — Lot de tests techniques :** fermée sans fusion, conformément au périmètre documentaire du projet.

Les statuts sont ceux observés lors de la reprise de l'audit. Ils devront être rafraîchis avant toute décision de fusion.

## 16. Décision de périmètre

Le dépôt reste un **guide méthodologique documentaire**. Les scripts, données synthétiques et cahiers de tests créés dans la branche du LOT 2 ne sont pas destinés à être intégrés dans `main`. La PR n°28 relative au LOT 1 a été fermée sans fusion. Les branches de travail consacrées aux lots techniques ne sont pas intégrées à `main`. Aucun autre lot technique ne doit être créé dans ce projet.

La revue finale porte sur la structure du guide, les contenus des chapitres, les références, les adaptations au contexte djiboutien, les procédures proposées, les canevas et la cohérence éditoriale.
