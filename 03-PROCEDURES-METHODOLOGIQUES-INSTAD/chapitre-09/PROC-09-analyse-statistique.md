# PROC-09 — Préparation, réalisation et validation de l’analyse statistique

**Statut :** procédure proposée, non adoptée institutionnellement.  
**Champ :** analyses de données d’enquêtes auprès des ménages et des individus.  
**Responsabilité :** responsable d’analyse et équipe méthodologique désignés pour l’enquête.

## 1. Objet

Organiser l’analyse depuis la validation des questions et du plan de tabulation jusqu’à la production, la vérification, l’interprétation et l’archivage des résultats.

## 2. Entrées requises

- protocole, objectifs et questionnaire de l’enquête ;
- plan de sondage et rapport de collecte ;
- fichier analytique validé et dictionnaire des variables ;
- poids finaux par unité d’analyse ;
- strates, PSU et autres variables de plan ;
- documentation des corrections, imputations et dérivations ;
- métadonnées et définitions des indicateurs ;
- règles de confidentialité et de publication applicables.

## 3. Étapes de la procédure

### Étape 1 — Valider les questions analytiques

Vérifier que chaque question correspond à un objectif, une population et des variables disponibles. Distinguer analyses principales, secondaires et exploratoires.

**Sortie :** matrice des questions et indicateurs.

### Étape 2 — Établir le plan de tabulation

Définir les tableaux, ventilations, périodes, unités, dénominateurs, mesures de précision et produits attendus. Vérifier la faisabilité au regard du questionnaire et de l’échantillon.

**Sortie :** plan de tabulation versionné.

### Étape 3 — Vérifier les données d’analyse

Contrôler la version du fichier, les identifiants, les doublons, les valeurs manquantes, les filtres, les unités, les catégories et les métadonnées. Confirmer que le fichier est celui qui a été validé après traitement.

**Sortie :** fiche de conformité du fichier analytique.

### Étape 4 — Paramétrer le plan de sondage

Définir le poids, les strates, les PSU, les unités de second degré et les méthodes de variance selon le plan exécuté. Tester le paramétrage avec un indicateur connu et vérifier les résultats.

**Sortie :** script et fiche de paramétrage du plan.

### Étape 5 — Produire les statistiques descriptives

Calculer les fréquences, proportions, totaux, moyennes, ratios, médianes et quantiles requis. Produire les effectifs non pondérés et les estimations pondérées.

**Sortie :** tableaux descriptifs et scripts.

### Étape 6 — Estimer la précision

Calculer erreurs-types, intervalles de confiance, coefficients de variation et effets de plan lorsque pertinents. Examiner les domaines avec peu d’observations et les strates/PSU insuffisantes.

**Sortie :** tableau de précision et alertes.

### Étape 7 — Réaliser les analyses bivariées

Produire les tableaux de contingence et choisir les tests adaptés au plan. Documenter les hypothèses, catégories regroupées et comparaisons multiples éventuelles.

**Sortie :** résultats d’association et note d’interprétation.

### Étape 8 — Estimer les modèles

Définir le modèle, les variables, les références, les transformations et les options liées au plan. Examiner les diagnostics, la stabilité et la portée des conclusions.

**Sortie :** résultats de modèle et rapport de diagnostics.

### Étape 9 — Construire tableaux et graphiques

Appliquer les gabarits de présentation, intégrer les poids et mesures de précision lorsque requis, ajouter les titres, unités, sources, périodes et notes.

**Sortie :** tableaux et visualisations provisoires.

### Étape 10 — Examiner comparabilité et limites

Pour toute comparaison temporelle ou entre sources, vérifier les définitions, populations, périodes, questionnaires, plans et pondérations. Documenter les ruptures et les hypothèses.

**Sortie :** fiche de comparabilité et note de limites.

### Étape 11 — Effectuer la revue méthodologique

Un relecteur vérifie les formules, dénominateurs, poids, variables de plan, erreurs-types, interprétations, arrondis, notes et cohérence entre tableaux et texte.

**Sortie :** fiche de revue et liste de corrections.

### Étape 12 — Valider, publier et archiver

Après correction, faire valider les produits par l’autorité compétente. Archiver les données d’entrée autorisées, scripts, paramètres, journaux, tableaux, graphiques et rapport final selon les règles de sécurité.

**Sortie :** dossier d’analyse reproductible et produits validés.

## 4. Contrôles bloquants

Ne pas déclarer l’analyse validée si :
- le fichier ou sa version n’est pas identifié ;
- la population, le dénominateur ou l’unité d’analyse est ambigu ;
- le poids ou les variables de plan requis sont absents ;
- les erreurs-types ne tiennent pas compte du plan alors que le plan l’exige ;
- les résultats peu précis ne sont pas signalés ;
- les comparaisons reposent sur des définitions incompatibles ;
- les conclusions causales dépassent le dispositif d’analyse ;
- les scripts et sorties ne peuvent pas être reproduits ou expliqués.

## 5. Rôles

- **Responsable d’enquête :** confirme les objectifs, le champ et les décisions opérationnelles.
- **Analyste/statisticien :** réalise les analyses et documente les méthodes.
- **Responsable des données :** garantit la version et la sécurité des fichiers.
- **Relecteur méthodologique :** contrôle les calculs et interprétations.
- **Responsable de publication :** vérifie la lisibilité et les métadonnées des produits.
- **Autorité compétente :** valide la diffusion selon la gouvernance applicable.

## 6. Traçabilité

Chaque produit doit comporter un identifiant, une date, une version de données, une version de script, les paramètres d’analyse, les résultats de contrôle, le statut de validation et les limites connues. Les fichiers sources ne sont jamais écrasés.
