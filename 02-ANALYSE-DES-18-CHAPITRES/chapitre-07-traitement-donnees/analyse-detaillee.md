# Chapitre 7 — Traitement des données : analyse détaillée

**Source :** UNSD, *Handbook of Surveys on Households and Individuals: Foundations and Emerging Approaches*, Final Draft soumis à la 57e session de la Commission de statistique des Nations Unies, avril 2026, chapitre 7, pages 7-1 à 7-28.  
**Statut :** analyse méthodologique de travail.

## 1. Objet et finalité du traitement

Le traitement transforme les données brutes en données finales adaptées à l’analyse et à la diffusion. Le résultat attendu doit être suffisamment exact, complet, cohérent, documenté et structuré pour être utilisé par les analystes et les utilisateurs autorisés.

Le manuel distingue notamment quatre qualités attendues : absence d’erreurs majeures influentes, présence des variables nécessaires, libellés et documentation compréhensibles, structure facilitant l’utilisation. Le traitement ne se réduit donc ni à la suppression des valeurs aberrantes ni au nettoyage informatique.

Le traitement peut commencer avant la fin de la collecte. Les contrôles de programmation, les données fictives, les tests de cohérence et les premières intégrations doivent être préparés dès la conception. Pour les opérations longues, le traitement par lots peut répartir la charge et accélérer la disponibilité des résultats.

## 2. Positionnement dans le cycle statistique

Le chapitre 7 correspond principalement à la phase 5 « Process » du GSBPM 5.2, tout en dépendant de décisions prises pendant la spécification des besoins, la conception, la construction et la collecte. Il alimente ensuite la pondération (chapitre 8), l’analyse (chapitre 9) et la diffusion (chapitre 10).

Le traitement est itératif : une correction peut imposer de reprendre un contrôle, un codage ou une variable dérivée. L’enchaînement n’est donc pas strictement linéaire.

## 3. Structure du chapitre ONU et analyse des dix domaines

### 3.1. Réception et intégration des données — section 7.2

Le traitement commence par la réception des données principales d’entretien et l’identification des fichiers auxiliaires utiles. Selon le mode de collecte, les transmissions peuvent être immédiates ou périodiques. Les unités de traitement peuvent être définies par grappe, zone géographique, équipe ou période.

Les contrôles initiaux doivent notamment vérifier :
- la présence des modules, instruments et variables attendus ;
- la validité des identifiants de cas ;
- l’appartenance des enregistrements au lot attendu ;
- l’absence de doublons entre lots déjà reçus ;
- la lisibilité et l’intégrité des fichiers.

Les données auxiliaires peuvent inclure le plan de sondage, les informations de suivi, les paradata, les données géographiques, les caractéristiques des enquêteurs ou des données administratives autorisées. Leur intégration exige des clés de rapprochement définies, des règles de correspondance et une traçabilité des enregistrements non appariés.

**Point de vigilance :** une fusion technique de fichiers ne garantit pas la qualité du rapprochement. Les identifiants, cardinalités, doublons et pertes doivent être contrôlés avant et après intégration.

### 3.2. Vérification et édition des données — section 7.3

Le manuel distingue le contrôle (identifier les erreurs ou incohérences) de l’édition (examiner ces anomalies et décider de corriger ou de conserver la valeur). Une correction subjective est une édition ; une valeur déterminée par une règle ou routine statistique appliquée de façon standardisée relève de l’imputation.

Les principales familles de contrôles sont :
- **structurels :** présence des variables et modules attendus, structure des fichiers, nombre d’enregistrements ;
- **de domaine ou de plage :** valeurs autorisées, formats, dates et codes valides ;
- **de cohérence :** compatibilité logique entre plusieurs réponses ;
- **de plausibilité :** valeurs possibles mais inhabituelles au regard de connaissances, distributions ou sources externes ;
- **de doublons et d’identifiants :** unicité et intégrité des unités.

Les contrôles peuvent être exécutés avant, pendant et après la collecte. Les anomalies doivent être hiérarchisées selon leur impact potentiel sur les estimations. Le manuel souligne l'intérêt de l’édition sélective : concentrer les interventions sur les erreurs susceptibles d’affecter sensiblement la qualité des résultats, plutôt que multiplier les corrections sans bénéfice démontré.

Chaque anomalie doit conduire à une décision documentée : correction autorisée, demande de vérification auprès de l’équipe, conservation avec indicateur de qualité, imputation ou exclusion justifiée. Une valeur ne doit jamais être modifiée silencieusement.

### 3.3. Classification et codification — section 7.4

Les réponses ouvertes doivent être converties en catégories structurées lorsque l’analyse l’exige. Les classifications statistiques assurent des catégories définies, exhaustives et mutuellement exclusives pour le champ auquel elles s’appliquent.

Le choix des nomenclatures doit être effectué en amont : activité économique, profession, niveau d’instruction, branche, statut ou autres domaines. Les versions et correspondances nationales doivent être conservées.

Le codage peut être manuel, automatisé ou mixte. Le codage manuel suppose un manuel de codification, une formation, des exemples et un mécanisme d’arbitrage. Le codage automatisé doit être évalué sur un échantillon de réponses codées indépendamment. Les cas ambigus, rares ou à fort impact doivent être soumis à une revue humaine.

Les réponses « autre » et les verbatim ne doivent pas être supprimés avant examen. Le texte original doit être conservé dans un fichier protégé ou un champ à accès restreint, selon les règles de confidentialité.

### 3.4. Programmation et calendrier des contrôles, éditions et codifications — section 7.5

Le calendrier du traitement doit être articulé avec la durée de collecte, les lots, les ressources et les échéances de publication. Les tâches peuvent être réalisées par lots pendant la collecte ou à la fin, selon la taille de l’opération et les risques.

Les contrôles portant sur les relations entre variables ou les valeurs influentes nécessitent parfois une proportion importante de l’échantillon ; ils peuvent être exécutés à une étape préfinale puis répétés sur le fichier complet.

Les contrôles liés à des variables imputées doivent être exécutés avant et après imputation. Le traitement doit prévoir des jalons, des versions de fichiers et des validations intermédiaires.

### 3.5. Imputation — section 7.6

L’imputation vise à traiter certaines valeurs manquantes ou incohérentes en utilisant une méthode explicite. Elle peut simplifier les analyses et améliorer la cohérence des résultats lorsque les règles sont bien conçues. Elle comporte toutefois des risques : biais, sous-estimation de l’incertitude, dépendance à des hypothèses et déformation des relations entre variables.

Il faut distinguer :
- la correction d’une erreur de saisie documentée ;
- l’imputation déterministe par règle ;
- l’imputation statistique, déterministe ou stochastique ;
- l’absence d’imputation, avec conservation du statut manquant.

Avant toute imputation, le type de non-réponse doit être étudié, les variables auxiliaires justifiées, la méthode testée et ses limites documentées. Les valeurs imputées doivent être identifiables séparément des valeurs observées. La proportion et la distribution des imputations doivent être publiées dans la documentation méthodologique pertinente.

L’imputation n’est pas une autorisation de fabriquer des réponses. Les décisions doivent être justifiées, reproductibles et proportionnées à l’importance de la variable.

### 3.6. Recodage et variables dérivées — section 7.7

Le recodage transforme des réponses en variables plus adaptées à l’analyse. Une variable dérivée combine une ou plusieurs variables sources selon une définition, une formule ou une classification.

Le manuel recommande de créer une nouvelle variable plutôt que d’écraser la variable d’origine. Cette règle garantit la reproductibilité, permet de modifier les regroupements et facilite l’audit.

Chaque variable dérivée doit comporter :
- un nom unique et un libellé ;
- une définition statistique ;
- les variables sources ;
- la formule ou la règle de calcul ;
- les valeurs et codes possibles ;
- le traitement des valeurs manquantes ;
- la version du programme et les tests effectués.

Les indicateurs normalisés doivent suivre leur définition officielle et préciser les éventuelles adaptations nationales.

### 3.7. Fichiers finaux pour l’analyse — section 7.8

Le fichier final est produit après intégration, contrôles, éditions, codification, imputations autorisées et calcul des variables dérivées. Il peut inclure les poids lorsque leur calcul est achevé et validé par les spécialistes responsables.

La préparation du fichier final doit notamment prévoir :
- la suppression ou la séparation des informations directement identifiantes ;
- la définition de fichiers analytiques et, si nécessaire, de fichiers de diffusion ;
- la cohérence entre unités, ménages, individus et modules ;
- la validation finale des indicateurs ;
- la comparaison macro avec les sources externes pertinentes ;
- la vérification des valeurs extrêmes et observations influentes ;
- la prise en compte du plan de sondage et des pondérations.

Le fichier de diffusion ne doit pas être confondu avec le fichier interne de travail. Les variables sensibles et les identifiants directs doivent être protégés.

### 3.8. Métadonnées — section 7.9

La documentation doit permettre de comprendre comment les données ont été collectées, intégrées, contrôlées, corrigées, codées et imputées. Elle doit également décrire les variables, catégories, unités, formats, classifications et transformations.

Le dictionnaire de données et le codebook sont essentiels. Ils doivent être synchronisés avec les fichiers effectivement livrés. Les scripts de traitement, les journaux d’exécution, les règles de validation et les versions doivent permettre de reproduire la production du fichier final.

### 3.9. Stockage et préservation — section 7.10

La stratégie de stockage doit être définie dès la préparation de l’enquête. Elle couvre toutes les étapes : réception, fichiers bruts, fichiers intermédiaires, fichiers de travail, fichiers finaux et archives.

Les données directement identifiantes doivent être séparées et protégées. Les règles de conservation, d’accès, de sauvegarde, de transfert et de suppression doivent être documentées. Les copies intermédiaires utiles à l’audit doivent être conservées pendant la durée définie, puis supprimées selon une procédure autorisée.

### 3.10. Approches émergentes — section 7.11

Le manuel évoque notamment l’intelligence artificielle pour assister le codage des réponses ouvertes, l’écriture de scripts, la détection d’anomalies et certaines tâches d’imputation.

Ces usages sont prometteurs mais doivent être évalués avant généralisation. Les sorties automatisées peuvent reproduire des erreurs, introduire des biais, divulguer des données ou manquer de stabilité. Le manuel insiste sur la prudence face à des approches encore émergentes.

Pour l’INSTAD, tout outil d’IA doit être considéré comme une assistance. La décision statistique finale, la validation des corrections et la responsabilité du fichier demeurent humaines. Les microdonnées confidentielles ne doivent pas être envoyées vers un service externe sans autorisation, base juridique, garanties contractuelles et mesures de sécurité appropriées.

## 4. Risques méthodologiques transversaux

| Risque | Conséquence possible | Mesure de maîtrise |
|---|---|---|
| Perte de lignes ou de modules lors de l’intégration | Sous-couverture et biais | Contrôle des volumes, identifiants et taux d’appariement |
| Doublons | Surreprésentation d’unités | Règles d’unicité et journal des doublons |
| Corrections non documentées | Absence de traçabilité | Journal des éditions et conservation des valeurs initiales |
| Contrôles trop stricts | Suppression de valeurs réelles | Seuils justifiés et revue des cas atypiques |
| Codage instable | Comparabilité réduite | Nomenclatures versionnées, formation et arbitrage |
| Imputation excessive | Biais et incertitude sous-estimée | Analyse des manquants et publication des taux imputés |
| Variables dérivées non reproductibles | Résultats divergents | Scripts versionnés et dictionnaire |
| Fuite d’identifiants | Atteinte à la confidentialité | Séparation, accès restreint et contrôle de divulgation |
| Usage non contrôlé de l’IA | Erreurs ou divulgation | Tests, validation humaine et interdiction des transferts non autorisés |

## 5. Livrables attendus du traitement

1. registre de réception des lots ;
2. rapport de contrôle d’intégrité et d’intégration ;
3. dictionnaire des variables et nomenclatures ;
4. catalogue des règles de contrôle et d’édition ;
5. registre des anomalies et décisions ;
6. rapport de codification ;
7. rapport d’imputation ;
8. scripts et journal de traitement ;
9. fichier analytique validé ;
10. dictionnaire final, rapport de qualité et dossier d’archivage.

## 6. Limites de l’analyse

Le manuel porte principalement sur les enquêtes auprès des ménages et des individus. Les traitements de données de recensement, d’entreprises, agricoles, de prix ou de sources administratives nécessitent des compléments spécialisés. Les seuils de contrôle, règles de correction, taux d’imputation et durées de conservation ne peuvent être fixés sans étude de chaque opération et des textes applicables à Djibouti.

## 7. Références

- UNSD, *Handbook of Surveys on Households and Individuals: Foundations and Emerging Approaches*, Final Draft, chapitre 7, notamment sections 7.1 à 7.11, pp. 7-2 à 7-28 : https://unstats.un.org/UNSDWebsite/statcom/session_57/documents/BG-3k-Handbook_on_Surveys_of_Household_and_Individuals-E.pdf
- UNECE, *Generic Statistical Business Process Model (GSBPM), Version 5.2*, mai 2025 : https://unece.github.io/GSBPM-5.2/
- UNSD, *United Nations National Quality Assurance Frameworks Manual for Official Statistics*, 2019 : https://unstats.un.org/unsd/methodology/dataquality/un-nqaf-manual/

**Statut :** analyse de travail. Les adaptations, exigences et procédures associées sont des propositions soumises à revue.
