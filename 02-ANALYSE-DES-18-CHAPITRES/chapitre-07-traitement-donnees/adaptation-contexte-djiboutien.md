# Chapitre 7 — Proposition d’adaptation au contexte djiboutien

**Statut :** propositions méthodologiques à examiner — aucune disposition ci-dessous n’est présentée comme une règle déjà adoptée par l’INSTAD.

## 1. Objectif national

Mettre en place un processus documenté de traitement des données d’enquête qui assure l’intégrité des fichiers reçus, la traçabilité des corrections, la cohérence des variables, la protection des répondants et la disponibilité de fichiers fiables pour la pondération, l’analyse et la diffusion.

L’approche proposée doit être proportionnée aux ressources, aux compétences, à la durée des opérations et aux systèmes effectivement autorisés par l’INSTAD.

## 2. Organisation proposée du traitement

Le traitement devrait être préparé dès la conception de l’enquête, et non après la fin du terrain. Un référent traitement devrait participer à la rédaction du questionnaire, au paramétrage des formulaires électroniques, aux tests pilotes, à la définition des identifiants et au plan d’analyse.

Une organisation possible, à adapter à chaque enquête, comprend :
- un responsable de traitement, chargé du plan, des validations et des arbitrages ;
- des statisticiens ou gestionnaires de données, chargés des contrôles, intégrations, scripts et rapports ;
- des spécialistes thématiques, chargés de valider les classifications et règles métier ;
- les responsables de collecte, sollicités pour clarifier les anomalies qui nécessitent un retour au terrain ;
- les responsables informatiques et de sécurité, chargés des environnements, accès, sauvegardes et transferts.

Cette répartition décrit des fonctions nécessaires, non un organigramme imposé.

## 3. Chaîne opérationnelle proposée

### Étape 1 — Préparation

- Définir les unités statistiques, les identifiants et les relations entre fichiers ménage, individu, logement et modules.
- Arrêter les formats, nomenclatures, règles de contrôle et conventions de nommage.
- Définir les variables sensibles, les fichiers d’identifiants et les profils d’accès.
- Préparer les scripts de réception, de validation et de transformation.
- Tester le circuit complet avec des données fictives ou pilotes.

### Étape 2 — Réception et sécurisation

- Réceptionner les lots par canal autorisé.
- Enregistrer la date, la source, le lot, la version de formulaire et le responsable de transmission.
- Conserver une copie brute non modifiée.
- Calculer une empreinte de fichier lorsque les outils le permettent.
- Contrôler l’intégrité, les identifiants, les volumes, les doublons et les fichiers manquants.
- Signaler immédiatement tout transfert incomplet ou non autorisé.

### Étape 3 — Intégration

- Relier les fichiers à partir de clés documentées.
- Contrôler les relations attendues : un ménage et plusieurs individus, plusieurs modules par unité, etc.
- Produire un bilan d’appariement et de non-appariement.
- Ne pas supprimer automatiquement les unités sans correspondance.
- Conserver les données de suivi séparées lorsqu’elles contiennent des informations identifiantes.

### Étape 4 — Contrôles et corrections

- Exécuter les contrôles structurels, de plage, de cohérence, de plausibilité et de doublons.
- Produire une liste d’anomalies avec un identifiant de cas non directement identifiant.
- Classer les anomalies selon leur gravité et leur impact statistique.
- Demander un retour au terrain lorsque cela est possible et justifié.
- Enregistrer la valeur initiale, la valeur retenue, le motif, la règle, l’auteur, la date et l’approbateur.
- Distinguer une correction certaine d’une valeur conservée mais signalée.

### Étape 5 — Codification et nomenclatures

- Utiliser les classifications internationales ou nationales applicables à la variable.
- Documenter le niveau de détail et les correspondances entre nomenclatures.
- Préparer un manuel de codification pour les réponses ouvertes.
- Effectuer un double codage sur un échantillon de contrôle lorsque le risque le justifie.
- Arbitrer les désaccords et versionner le codebook.
- Maintenir les verbatim dans un espace protégé, séparé du fichier analytique lorsque nécessaire.

### Étape 6 — Imputation et variables dérivées

- Analyser les causes et profils des valeurs manquantes.
- Définir les variables admissibles à l’imputation et les méthodes autorisées pour l’enquête.
- Tester les méthodes sur un jeu de données de travail.
- Marquer les valeurs imputées et produire un rapport.
- Créer les variables dérivées sans écraser les variables sources.
- Faire valider les formules par les spécialistes thématiques.

### Étape 7 — Validation finale

- Vérifier les volumes, identifiants, valeurs manquantes et doublons résiduels.
- Contrôler les indicateurs clés avec les poids définitifs, lorsque ceux-ci sont disponibles.
- Comparer les ordres de grandeur avec des sources externes pertinentes sans forcer une concordance artificielle.
- Vérifier la cohérence avec le questionnaire, le plan de sondage et le plan de tabulation.
- Séparer fichier interne, fichier d’analyse et fichier destiné à la diffusion.

### Étape 8 — Documentation et archivage

- Livrer le dictionnaire, le codebook, les scripts, les journaux et les rapports.
- Documenter toutes les transformations et versions.
- Définir les durées de conservation et les modalités de destruction autorisée.
- Archiver les données brutes et les fichiers finaux dans des espaces distincts et contrôlés.
- Tester la restauration des sauvegardes.

## 4. Principes d’application pour Djibouti

- **Multilinguisme :** préserver les réponses originales et les versions linguistiques du questionnaire ; distinguer traduction, harmonisation et codification.
- **Hétérogénéité territoriale :** vérifier les identifiants géographiques et les nomenclatures de régions, districts, localités et zones de dénombrement utilisés dans chaque opération.
- **Connectivité variable :** prévoir les réceptions différées et les lots hors ligne, avec contrôle des versions et des doublons à la synchronisation.
- **Capacités et logiciels :** choisir les outils selon les compétences, la taille des données, la reproductibilité et les contraintes de sécurité ; éviter de prescrire un logiciel unique.
- **Données sensibles :** limiter les copies, séparer les identifiants, contrôler les exports et éviter les services externes non autorisés.
- **Continuité :** documenter les scripts afin que le traitement puisse être repris par une autre équipe autorisée.

## 5. Outils possibles — sans prescription institutionnelle

Selon les systèmes effectivement autorisés et maîtrisés, le circuit peut associer :
- outils de collecte et d’export : ODK, KoboToolbox, CSPro ou système institutionnel ;
- traitement statistique : R, Stata, Python ou autre logiciel autorisé ;
- contrôle de version des scripts : dépôt Git privé ou espace institutionnel sécurisé ;
- documentation : dictionnaire de données, codebook, journal d’anomalies et fiche de livraison.

Le choix final doit tenir compte des licences, de la sécurité, des possibilités de fonctionnement hors ligne, de l’interopérabilité et de la capacité de maintenance.

## 6. Points à faire valider

1. Autorité habilitée à valider les règles d’édition et d’imputation.
2. Nomenclatures nationales et versions à retenir.
3. Règles de séparation des données identifiantes.
4. Environnements de stockage et de transfert autorisés.
5. Durées de conservation par type de fichier.
6. Seuils d’alerte et critères de qualité propres à chaque enquête.
7. Format des fichiers analytiques et de diffusion.
8. Conditions d’usage de l’IA et des outils automatisés.

**Conclusion :** l’adaptation proposée vise à établir une chaîne de traitement contrôlable et reproductible, sans imposer de seuils universels ni préjuger des décisions institutionnelles.
