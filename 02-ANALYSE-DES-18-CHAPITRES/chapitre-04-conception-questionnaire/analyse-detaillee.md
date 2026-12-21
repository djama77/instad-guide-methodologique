# Chapitre 4 — Conception des questionnaires, traduction et instrumentation

**Référence principale :** United Nations Statistics Division (2026), *UN Handbook of Surveys on Households and Individuals*, chapitre 4, pages imprimées 4-1 à 4-69.

**Statut :** analyse méthodologique et adaptation proposées pour examen. Ce document ne constitue pas une procédure officiellement approuvée par l’INSTAD.

## 1. Objet et portée

Le chapitre 4 traite de la transformation des besoins statistiques en un instrument de collecte compréhensible par les répondants, administrable par les enquêteurs et exploitable par les équipes de traitement et d’analyse.

La conception englobe la définition des objectifs de mesure et des variables, la sélection ou la création des questions, les modalités de réponse, l’organisation des modules, la conception papier, les spécifications électroniques, la traduction, l’évaluation, les prétests, le choix du système de collecte, la programmation, les tests et la documentation.

Le manuel distingue trois produits interdépendants : le questionnaire de référence, les spécifications fonctionnelles et l’instrument de collecte effectivement programmé. Le questionnaire présente le contenu ; les spécifications décrivent les règles ; l’instrument exécute ces règles.

Le chapitre est principalement orienté vers les enquêtes auprès des ménages et des individus, en particulier les modes CAPI, CATI, web et papier. Ses principes peuvent inspirer d’autres opérations statistiques, sous réserve d’adaptations spécifiques.

## 2. Section 4.1 — Vue d’ensemble

### 2.1. Un processus itératif

La conception n’est pas strictement linéaire. Une revue peut révéler une ambiguïté ; la traduction peut mettre en évidence une difficulté dans la langue source ; la programmation peut révéler une règle imprécise ; les tests peuvent conduire à modifier une question, une modalité ou un filtre. Il faut donc prévoir des retours entre les étapes, avec des versions et décisions traçables.

### 2.2. Produits de conception

Les principaux produits sont :
1. le contenu du questionnaire : questions, instructions, modalités et ordre ;
2. le questionnaire de référence, lisible par les équipes et utilisateurs ;
3. les spécifications électroniques : variables, filtres, sauts, boucles, contrôles et calculs ;
4. le questionnaire papier, lorsque ce mode est utilisé ;
5. l’instrument électronique ;
6. les traductions, glossaires et notes linguistiques ;
7. les rapports de revue, de prétest, les anomalies et les décisions de validation.

Ces produits doivent être cohérents et gérés par versions.

### 2.3. Trois catégories d’utilisateurs

L’instrument doit répondre aux besoins :
- du répondant, qui doit comprendre les questions et pouvoir répondre ;
- de l’enquêteur, qui doit administrer uniformément le questionnaire ;
- de l’analyste, qui doit recevoir des données structurées et documentées.

Une interface pratique pour le programmeur ne suffit pas si elle complique l’entretien ou rend les données difficiles à analyser.

### 2.4. Positionnement dans le GSBPM

Le chapitre contribue principalement à la phase 2 — Design — et à la phase 3 — Build — du GSBPM 5.2. Il influence également la phase 4 — Collect — et la phase 5 — Process — car la qualité de l’instrument conditionne la qualité des données produites. La documentation et le retour d’expérience contribuent à la phase 8 — Evaluate.

## 3. Section 4.2 — Contenu du questionnaire

### 3.1. Objectifs de recherche et plan d’analyse

La conception doit commencer par les objectifs de recherche et le plan d’analyse. Pour chaque information envisagée, l’équipe doit préciser le phénomène mesuré, la population concernée, le concept, la variable, la période de référence, les désagrégations attendues et l’analyse prévue.

Cette démarche évite de collecter des informations inutilisées et réduit le risque d’omettre des variables essentielles. Chaque question doit être reliée à un objectif et à une utilisation analytique. Les définitions, critères d’inclusion et d’exclusion, période de référence et population d’intérêt doivent être transmis aux concepteurs.

**Exemple :** mesurer la situation d’activité suppose de préciser les concepts d’emploi, de chômage, d’activité, de recherche d’emploi, de disponibilité et les périodes de référence correspondantes. Une question générale telle que « Travaillez-vous ? » peut être insuffisante pour identifier certaines activités occasionnelles, saisonnières ou non rémunérées selon la définition retenue.

### 3.2. Réutiliser, adapter ou créer les questions

Trois stratégies sont possibles.

**Réutilisation.** Elle peut renforcer la comparabilité avec des enquêtes antérieures ou des programmes internationaux. Il faut vérifier la définition du concept, la population cible, la période de référence, le mode, les modalités, la langue et les résultats des tests antérieurs. Une question existante n’est pas automatiquement adaptée à un nouveau contexte.

**Adaptation.** Elle peut porter sur le vocabulaire, les exemples, les unités de mesure, les modalités, le format ou la présentation. Les catégories de produits consommés, les unités et les pratiques varient notamment entre pays. Les adaptations doivent être discutées avec des personnes connaissant la population cible et documentées afin de préserver autant que possible la comparabilité. Les programmes MICS illustrent l’équilibre entre un noyau harmonisé et des modules adaptés au contexte national.

**Création.** Lorsqu’aucune question existante ne mesure convenablement le concept, le thème général est décomposé en sous-thèmes puis en concepts mesurables. Les groupes de discussion et entretiens approfondis peuvent révéler les expériences, termes et dimensions à prendre en compte. Les résultats qualitatifs doivent être synthétisés pour guider la rédaction.

Toute question réutilisée ou adaptée devrait indiquer sa source et la justification des modifications. Toute question nouvelle devrait être justifiée par un besoin statistique identifié.

### 3.3. Questions factuelles et subjectives

Les questions factuelles portent sur des caractéristiques, événements ou comportements théoriquement vérifiables. Les questions subjectives mesurent notamment connaissances, perceptions, sentiments, attitudes et jugements. La distinction n’est pas toujours absolue : même une question apparemment factuelle peut dépendre de l’interprétation du répondant.

Une bonne question doit :
- avoir un sens compris de manière suffisamment homogène ;
- porter sur une information que le répondant peut connaître ;
- proposer des modalités permettant une réponse appropriée ;
- porter sur une information à laquelle le répondant est disposé à répondre sincèrement.

### 3.4. Formulation des questions

Les principes de rédaction comprennent :
- employer des mots simples et familiers ;
- éviter le jargon, les termes ambigus et les expressions trop techniques ;
- utiliser une syntaxe courte et claire ;
- éviter les questions doubles, orientées ou inutilement négatives ;
- définir les périodes de référence et unités ;
- éviter les parenthèses et barres obliques qui peuvent rendre la lecture incertaine ;
- distinguer le texte lu au répondant des consignes à l’enquêteur.

La simplicité de formulation ne doit pas altérer la rigueur du concept statistique.

### 3.5. Questions sensibles

Les questions relatives aux revenus, à la santé, aux violences, aux comportements privés ou à d’autres sujets sensibles nécessitent une attention particulière. Le mode de collecte doit être adapté au thème et au contexte. Un questionnaire peut, par exemple, combiner entretien avec enquêteur et module auto-administré privé.

Il convient d’expliquer la finalité de la question, d’éviter les formulations culpabilisantes, de protéger la confidentialité dans les conditions réelles de l’opération, de former les enquêteurs et de tester l’acceptabilité. Le placement des questions sensibles vers la fin peut être pertinent dans certains cas, mais doit être examiné selon le contexte et les risques d’abandon.

### 3.6. Modalités de réponse

Les questions ouvertes recueillent les réponses dans les propres mots du répondant. Elles peuvent révéler des éléments inattendus, mais nécessitent un travail de codification et d’analyse. Les questions fermées facilitent la structuration et le traitement, à condition que les catégories soient complètes, compréhensibles et adaptées à la population.

Les modalités doivent éviter les catégories trop étroites et prévoir, lorsque nécessaire, « Autre, préciser », sans en faire une solution systématique. Les cartes de réponse peuvent aider en entretien face-à-face lorsque la liste est longue.

Les échelles d’accord/désaccord doivent être utilisées avec discernement : elles peuvent favoriser l’acquiescement et produire des réponses moins valides. Lorsque c’est possible, des modalités directement liées au concept mesuré sont préférables.

### 3.7. Étendue et longueur

Le questionnaire doit être limité aux informations nécessaires. Une durée excessive peut augmenter la fatigue, les non-réponses, les erreurs, les abandons et les coûts. Il faut arbitrer le contenu en fonction des objectifs, du plan d’analyse, du budget et de la charge imposée au répondant.

L’utilisation de sources administratives peut parfois réduire le nombre de questions, mais seulement après vérification de la qualité, de la couverture, de la compatibilité, de la gouvernance des données et des règles de confidentialité et de consentement.

### 3.8. Organisation des questions

Les questionnaires peuvent être organisés en modules thématiques et selon le niveau d’observation : ménage, individu, enfant ou autre unité. Les filtres doivent déterminer correctement l’éligibilité aux modules. Il est généralement utile de commencer par des questions simples et non sensibles pour établir la relation avec le répondant.

L’ordre des questions peut influencer les réponses par des effets de contexte. Ces effets doivent être examinés pendant l’évaluation et les tests. La structuration modulaire facilite la navigation, la programmation et la documentation.

### 3.9. Traduisibilité dès la conception

La traduction doit être anticipée. Une évaluation de traduisibilité peut repérer les formulations ambiguës ou difficiles à transférer dans les langues cibles. Une traduction anticipée de certains éléments avant la finalisation peut également révéler des problèmes dans le texte source. Ces retours peuvent justifier une reformulation ou une note explicative.

### 3.10. Documentation

Les choix de questions, les justifications, les adaptations, les résultats de tests, les arbitrages et les versions doivent être documentés. Cette documentation facilite la transparence, la reproductibilité, la collaboration et la préparation des enquêtes ultérieures. Elle doit être intégrée aux métadonnées de l’opération selon les modalités de diffusion retenues.

## 4. Section 4.3 — Conception technique des questionnaires papier

Le format, la mise en page et la présentation visuelle peuvent influencer les erreurs de mesure et la charge de travail.

Pour un questionnaire auto-administré, les consignes doivent être faciles à reconnaître, les questions lisibles et la navigation intuitive. Les sauts doivent être limités et signalés clairement.

Pour un questionnaire administré par enquêteur, les instructions internes doivent être visuellement distinctes du texte lu au répondant. Les couleurs, images, cartes, symboles et caractères doivent être lisibles et accessibles.

Lorsque le PAPI est utilisé, il est utile de disposer d’une structure électronique de référence permettant de reproduire les filtres et contrôles lors de la saisie. Un dispositif papier peut ainsi être intégré à une chaîne de qualité contrôlée, même lorsque les conditions de terrain ne permettent pas l’usage d’appareils électroniques.

## 5. Section 4.4 — Spécifications pour la collecte électronique

Les spécifications doivent être préparées parallèlement au questionnaire. Elles guident les programmeurs et réduisent les erreurs et les allers-retours.

Elles doivent décrire :
- les identifiants et noms de variables ;
- les types et modalités de réponse ;
- les filtres, sauts et conditions d’affichage ;
- les boucles et répétitions ;
- les calculs ;
- les contrôles de cohérence et de plage ;
- les messages d’erreur et avertissements ;
- les consignes aux enquêteurs ;
- les langues ;
- les règles d’export et de validation.

Les conventions doivent être explicitées : distinction du texte lu, des instructions enquêteur et des consignes de programmation, présentation des noms de variables et représentation des filtres.

Il faut distinguer les contrôles bloquants, réservés aux erreurs certaines, des avertissements qui signalent des valeurs inhabituelles mais possibles. Une valeur atypique ne doit pas être rejetée automatiquement si elle peut correspondre à une situation réelle.

Pour l’INSTAD, les modèles MOD-02, MOD-03 et MOD-04 déjà déposés couvrent respectivement le questionnaire maître, le dictionnaire des variables et les spécifications électroniques. La correspondance entre identifiants de questions, variables et programme doit être systématique.

## 6. Section 4.5 — Traduction

La traduction statistique doit préserver le concept mesuré, le sens de la question, les modalités et la comparabilité. Elle ne se limite pas à remplacer des mots.

### 6.1. TRAPD

Le manuel recommande l’approche collective TRAPD :
- **T — Translation :** au moins deux traductions indépendantes en parallèle ;
- **R — Review :** discussion comparative de tous les items ;
- **A — Adjudication :** arbitrage des désaccords non résolus ;
- **P — Pretesting :** prétest qualitatif et/ou quantitatif auprès de la population cible ;
- **D — Documentation :** conservation des problèmes, choix et décisions.

Cette méthode permet de comparer les formulations et d’identifier les expressions trop littérales ou inadaptées. Le manuel considère que la rétrotraduction utilisée seule est moins robuste, car elle peut produire des formulations littérales sans garantir une équivalence naturelle et conceptuelle.

### 6.2. Équivalence et glossaire

La traduction doit préserver le concept, la période de référence, le niveau d’observation, les catégories, la précision et la neutralité. Un glossaire doit définir les termes importants et les choix terminologiques.

### 6.3. Adaptation linguistique à Djibouti

Selon la population et le protocole, des versions en français, arabe, somali ou afar peuvent être nécessaires. Il ne faut pas présumer que toutes les langues sont nécessaires à toutes les opérations. Le choix doit être documenté selon la population cible, les zones, les capacités linguistiques, les usages locaux, les besoins de comparabilité, les coûts et le calendrier.

Les équipes régionales peuvent contribuer aux tests et à l’identification des termes, sans modifier seules une version approuvée. Les responsabilités de validation doivent être établies par l’INSTAD.

### 6.4. Traduction automatique et IA

La traduction automatique peut accélérer certaines tâches, mais présente des risques d’erreur contextuelle, d’omission et de formulation artificielle. Elle ne doit pas être utilisée sans postédition et vérification humaine. L’IA générative peut signaler des ambiguïtés ou proposer des variantes, mais ses propositions doivent être examinées par des spécialistes et des locuteurs compétents. Le manuel souligne que les preuves restent insuffisantes pour établir certaines recommandations définitives sur l’IA générative appliquée à la traduction des questionnaires.

## 7. Section 4.6 — Évaluation et tests

L’évaluation par experts et les tests auprès de personnes de la population cible sont complémentaires.

### 7.1. Revue experte

Les méthodologues et spécialistes thématiques examinent les concepts, formulations, modalités et parcours. Cette méthode est rapide et relativement peu coûteuse, mais ne remplace pas les tests auprès des répondants.

### 7.2. Outils d’évaluation

Les grilles et outils d’appréciation permettent de repérer les ambiguïtés, termes difficiles, formulations orientées et problèmes potentiels. Ils soutiennent la revue sans remplacer le jugement méthodologique.

### 7.3. Entretiens cognitifs

Ils permettent de comprendre comment les répondants interprètent les questions, se rappellent les informations, formulent leur jugement et choisissent une réponse. Ils sont particulièrement utiles pour les questions nouvelles, sensibles, traduites ou culturellement complexes.

### 7.4. Prétest sur le terrain

Le prétest examine l’instrument dans des conditions proches de la collecte réelle. Les participants doivent présenter des caractéristiques pertinentes par rapport à la population cible. Un échantillon non probabiliste peut convenir, car l’objectif est d’identifier des problèmes de fonctionnement et de compréhension, non de produire des estimations représentatives.

Les observations des répondants et des enquêteurs doivent être recueillies rapidement après l’entretien. Le manuel situe le prétest après la formation initiale des enquêteurs et avant le pilote complet.

### 7.5. Prétest et pilote

Le prétest vérifie principalement les questions, la compréhension, les filtres, les modalités et la durée. Le pilote examine également l’organisation globale, les équipes, équipements, procédures et flux opérationnels. Les deux étapes sont complémentaires et ne doivent pas être confondues.

## 8. Section 4.7 — Détermination du système de collecte

Un système de collecte comprend plus que le formulaire visible : gestion de l’échantillon, filtres, sauts, randomisation éventuelle, suivi des contacts, contrôles de qualité, tableaux de bord et fonctions spécifiques aux modes.

Le choix doit reposer sur les besoins réels et examiner :
- les fonctionnalités de questionnaire ;
- le fonctionnement hors connexion et la synchronisation ;
- la gestion des utilisateurs et la sécurité ;
- le multilinguisme ;
- les exports et l’interopérabilité ;
- les tableaux de bord ;
- l’accessibilité ;
- la maintenance et l’assistance ;
- les coûts de formation, d’hébergement et de fonctionnement.

Il n’existe pas de logiciel universellement meilleur. La solution doit être adaptée aux opérations et aux capacités de l’organisation. Les systèmes multimodes peuvent simplifier la centralisation, mais les différences de réponse entre modes doivent être examinées.

Pour les enquêtes dans les régions de l’intérieur, l’INSTAD devrait notamment évaluer la connectivité, le mode hors connexion, la synchronisation différée, l’autonomie des appareils, la récupération après incident, la sécurisation et l’assistance technique.

## 9. Section 4.8 — Programmation et tests

La programmation transforme les spécifications en instrument. Elle ne doit pas autoriser le programmeur à modifier de sa propre initiative les textes, modalités ou règles de passage. Toute modification doit être examinée et approuvée par l’équipe responsable.

L’instrument doit être conçu pour l’enquêteur, le répondant et l’analyste.

Le manuel recommande une programmation progressive :
1. programmer un questionnaire squelette avec variables, textes, modalités et instructions essentielles ;
2. tester la complétude et l’exactitude de cette structure ;
3. ajouter les traductions, filtres, conditions, randomisations et fonctionnalités avancées.

Les tests doivent couvrir les questions, modalités, filtres, boucles, calculs, contrôles, messages, langues, profils d’accès, exports, fonctionnement hors connexion, synchronisation et sécurité.

Chaque anomalie doit être enregistrée, qualifiée, corrigée puis retestée. Les tests de non-régression sont nécessaires pour vérifier qu’une correction ne provoque pas de nouveaux défauts. La version terrain doit être identifiée et validée ; toute modification en collecte doit être autorisée et tracée.

## 10. Section 4.9 — Approches émergentes

Le manuel examine notamment la traduction automatique, l’IA générative et le traitement automatisé des réponses ouvertes.

Les usages possibles de l’IA comprennent :
- proposer des formulations alternatives ;
- signaler des ambiguïtés ;
- aider à examiner des questions ;
- assister la traduction ;
- contribuer au classement des réponses ouvertes ;
- signaler des incohérences de codification.

Les limites comprennent les biais, erreurs de contexte, performances variables selon les langues et groupes, et difficultés à interpréter les réponses complexes ou implicites.

Pour l’INSTAD, l’IA pourrait être progressivement intégrée à l’assistance à la conception, aux contrôles de cohérence, à la génération de cas de test et à la classification assistée. Elle doit rester un outil d’assistance : les décisions méthodologiques, traductions finales, validations et modifications en production nécessitent une approbation humaine. Les données confidentielles ne doivent pas être envoyées à des outils non autorisés.

## 11. Section 4.10 — Ressources et outils

La liste des logiciels présentée par le manuel reflète les ressources disponibles au moment de sa publication et ne constitue ni un classement ni une prescription.

Une évaluation pour l’INSTAD devrait comparer les fonctionnalités, le hors-ligne, le multilinguisme, la sécurité, les exports, l’interopérabilité, la maintenance, le coût total et la pérennité.

Le meilleur outil est celui qui répond aux besoins réels de l’opération et de l’institution, dans les limites des ressources disponibles.

## 12. Synthèse des enseignements

Dix principes structurent le chapitre :
1. construire le questionnaire à partir des objectifs et du plan d’analyse ;
2. justifier chaque question ;
3. employer des formulations compréhensibles et neutres ;
4. proposer des modalités adaptées à la population ;
5. maîtriser la durée et la charge du questionnaire ;
6. préserver l’équivalence des traductions et les tester ;
7. rédiger les spécifications en parallèle du questionnaire ;
8. programmer selon les spécifications approuvées ;
9. tester l’instrument tout au long du processus ;
10. documenter les décisions, versions, anomalies et corrections.

## 13. Chaîne opérationnelle proposée pour l’INSTAD

La chaîne de travail proposée est la suivante :

1. besoins et objectifs statistiques ;
2. élaboration du questionnaire ;
3. dictionnaire et spécifications ;
4. traduction et adaptation ;
5. revue experte, entretiens cognitifs et prétest ;
6. programmation et tests ;
7. validation et diffusion contrôlée.

Cette chaîne n’est pas strictement linéaire : les difficultés constatées peuvent conduire à reprendre une étape antérieure.

### 13.1. Correspondance avec les modèles déjà déposés

| Besoin | Modèle |
|---|---|
| Traçabilité objectifs-questions | MOD-01 |
| Questionnaire maître | MOD-02 |
| Variables et métadonnées | MOD-03 |
| Spécifications électroniques | MOD-04 |
| Guide enquêteur | MOD-05 |
| Traduction et arbitrage | MOD-06 |
| Prétest | MOD-07 |
| Tests techniques | MOD-08 |
| Validation | MOD-09 |
| Gestion des versions | MOD-10 |
| Anomalies et corrections | MOD-11 |
| Retour d’expérience | MOD-12 |

### 13.2. Contrôles proposés avant collecte

Le dossier de l’opération devrait permettre de vérifier :
- la justification de chaque question ;
- la cohérence objectifs-variables-questionnaire ;
- la complétude du dictionnaire ;
- les versions linguistiques nécessaires ;
- la réalisation des revues et prétests prévus ;
- la réussite des tests fonctionnels ;
- l’absence d’anomalie critique non résolue ;
- la conformité entre version programmée et version validée ;
- la traçabilité des décisions et modifications ;
- l’autorisation de l’autorité compétente.

Ces contrôles sont des propositions à examiner et à formaliser. Ils ne créent aucune délégation de signature.

## 14. Risques et conditions d’application

| Risque | Conséquence | Mesure de maîtrise |
|---|---|---|
| Questions sans objectif d’analyse | Collecte inutile | Matrice de traçabilité |
| Concepts mal définis | Erreurs de mesure | Définitions et revue |
| Traduction littérale | Mauvaise compréhension | TRAPD et prétest |
| Questionnaire trop long | Fatigue et abandons | Revue du contenu et de la durée |
| Spécifications incomplètes | Erreurs de programmation | Modèle de spécifications |
| Contrôles trop stricts | Rejet de réponses valides | Tests et avertissements |
| Versions non maîtrisées | Données non comparables | Registre des versions |
| IA non contrôlée | Erreurs ou biais | Validation humaine |

Les conditions préalables comprennent la disponibilité des équipes statistiques et informatiques, la définition des responsabilités, la maîtrise des langues nécessaires, la protection des données et un circuit de validation documenté.

## 15. Conclusion

La qualité d’une enquête dépend largement de la qualité de son instrument. Le questionnaire n’est pas un simple formulaire : il résulte d’un processus méthodologique qui relie besoins, concepts, variables, questions, langues, spécifications, programmation et contrôles.

Pour l’INSTAD, l’enjeu est de disposer d’une méthode commune permettant aux équipes centrales et régionales de préparer des questionnaires cohérents, de réduire les erreurs de mesure, de maîtriser les versions et de garantir la traçabilité des décisions.

L’analyse détaillée complète les procédures, exigences, indicateurs et modèles déjà déposés. La validation institutionnelle demeure une étape distincte.

## 16. Références principales

- United Nations Statistics Division (2026), *UN Handbook of Surveys on Households and Individuals*, chapitre 4, pages imprimées 4-1 à 4-69.
- UNECE (2025), *Generic Statistical Business Process Model (GSBPM), version 5.2*.
- Harkness (2003) ; Harkness, Pennell et Schoua-Glusberg (2004), travaux sur les méthodes de traduction et TRAPD.
- Willis (2005), *Cognitive Interviewing: A Tool for Improving Questionnaire Design*.
- Fowler (1995, 2014), travaux sur la conception des questionnaires.
- Dillman, Smyth et Christian (2014), *Internet, Phone, Mail, and Mixed-Mode Surveys*.
- UNICEF (2025), directives de personnalisation des questionnaires MICS.

Les références bibliographiques détaillées et liens doivent être conservés dans le dossier des références internationales du dépôt.
