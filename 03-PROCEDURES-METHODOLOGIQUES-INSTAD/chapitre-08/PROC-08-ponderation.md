# PROC-08 — Calcul, contrôle et validation des poids d’enquête

**Statut :** procédure proposée, non adoptée institutionnellement.  
**Champ :** enquêtes probabilistes auprès des ménages et des individus, sous réserve de leur plan de sondage.  
**Responsabilité :** équipe méthodologique désignée par la direction de l’opération statistique.

## 1. Objet

Décrire les étapes de préparation, de calcul, de contrôle, de validation et de documentation des poids d’enquête, depuis les probabilités d’inclusion jusqu’aux poids finaux destinés à l’estimation.

## 2. Documents d’entrée

- protocole et plan de sondage approuvés ;
- base de sondage et historique de sélection ;
- probabilités de sélection à chaque degré ;
- fichier exhaustif des unités sélectionnées et statuts de terrain ;
- fichier des répondants et non-répondants ;
- variables auxiliaires documentées ;
- totaux de population candidats au calage ;
- dictionnaire des données et versions des fichiers.

## 3. Étapes de la procédure

### Étape 1 — Vérifier le plan exécuté

Comparer le plan prévu au plan réalisé. Contrôler les strates, unités primaires, unités secondaires, probabilités de sélection, allocations et éventuelles déviations. Toute modification du plan doit être documentée.

**Sortie :** fiche de conformité du plan de sondage.

### Étape 2 — Définir les unités d’analyse

Préciser si le poids concerne le ménage, l’individu ou une autre unité. Vérifier que l’identifiant est unique et que chaque unité du fichier répondant correspond à une unité sélectionnée.

**Sortie :** dictionnaire des unités et identifiants.

### Étape 3 — Calculer les probabilités d’inclusion et poids de base

Calculer la probabilité finale d’inclusion selon les degrés de sélection et les règles du plan. Calculer :

\[
d_k=1/\pi_k
\]

Contrôler que les probabilités sont positives et cohérentes avec le plan. Les poids de base ne doivent pas être déduits du seul effectif observé.

**Sortie :** fichier des poids de base et note de calcul.

### Étape 4 — Traiter les statuts d’éligibilité

Classer chaque unité comme admissible, non admissible ou d’éligibilité inconnue. Si des unités restent d’éligibilité inconnue, déterminer si un ajustement est nécessaire et définir les groupes pertinents.

**Sortie :** tableau des statuts et, si nécessaire, facteurs d’ajustement.

### Étape 5 — Analyser la non-réponse totale

Calculer les taux de réponse selon les définitions de l’enquête. Examiner les différences par strate, domaine et variables disponibles pour répondants et non-répondants.

**Sortie :** rapport de non-réponse et proposition de méthode.

### Étape 6 — Appliquer l’ajustement de non-réponse si justifié

Choisir une méthode par classes ou un modèle de propension à répondre selon les données disponibles. Documenter les variables, regroupements, hypothèses, diagnostics et facteurs. Ne pas confondre non-réponse totale et non-réponse à un item.

**Sortie :** poids ajustés et rapport de modèle ou de classes.

### Étape 7 — Examiner les totaux auxiliaires

Pour chaque source candidate, documenter le producteur, la date, la population, l’unité, le niveau géographique, les définitions et les limites. Vérifier la comparabilité avec l’enquête.

**Sortie :** matrice de compatibilité des totaux.

### Étape 8 — Effectuer le calage, si les conditions sont réunies

Choisir les variables et totaux de calage, la méthode et les contraintes. Vérifier la convergence, la reproduction des totaux, les poids extrêmes et les cellules insuffisamment représentées.

**Sortie :** poids calés et rapport de calage.

### Étape 9 — Examiner la distribution des poids

Produire les statistiques descriptives, quantiles, coefficients de variation, taille effective de Kish, effets de pondération indicatifs et analyses par domaine. Comparer les poids à chaque étape.

**Sortie :** tableau de diagnostics avant/après.

### Étape 10 — Décider d’un éventuel trimming

Le trimming est facultatif et ne doit être envisagé qu’après analyse des poids extrêmes et de leur influence. Toute décision précise les seuils, la méthode, le biais potentiel et les effets sur les contraintes de calage. Recalculer les diagnostics après intervention.

**Sortie :** décision motivée et résultats comparatifs, ou justification de non-recours.

### Étape 11 — Valider les poids finaux

Un responsable méthodologique distinct du calculateur, lorsque l’organisation le permet, examine les formules, les données, les diagnostics et les résultats. Les anomalies non résolues sont consignées.

**Sortie :** procès-verbal ou fiche de validation méthodologique.

### Étape 12 — Documenter et archiver

Archiver les scripts, paramètres, sources, versions des fichiers, journaux d’exécution, poids intermédiaires, poids finaux et rapport. Diffuser les poids finaux adaptés à chaque unité d’analyse, avec les métadonnées nécessaires.

**Sortie :** dossier de pondération versionné et rapport final.

## 4. Contrôles bloquants

Le calcul ne peut être déclaré validé si :
- les probabilités d’inclusion ne sont pas traçables ;
- l’unité d’analyse ou la population cible est ambiguë ;
- les statuts d’éligibilité et de réponse ne sont pas documentés ;
- les totaux de calage ne sont pas identifiés ou leur compatibilité n’a pas été examinée ;
- les écarts de calage ou anomalies numériques ne sont pas expliqués ;
- une modification manuelle des poids n’est pas tracée ;
- les poids finaux ne peuvent pas être reproduits à partir des fichiers et paramètres archivés.

## 5. Rôles

- **Responsable d’enquête :** fournit le plan approuvé, les écarts de terrain et les décisions opérationnelles.
- **Statisticien chargé de la pondération :** réalise les calculs, diagnostics et documentation.
- **Responsable méthodologique :** examine les choix et valide les résultats selon la gouvernance de l’enquête.
- **Responsable informatique / données :** sécurise les fichiers, versions, accès et sauvegardes.
- **Autorité compétente :** approuve les décisions institutionnelles lorsque nécessaire.

## 6. Traçabilité

Chaque version doit porter un identifiant, une date, un auteur, les données d’entrée, le code, les paramètres, les contrôles exécutés et les décisions prises. Les poids bruts et les versions antérieures ne sont pas écrasés.
