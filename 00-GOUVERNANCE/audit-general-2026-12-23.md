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

Le workflow GitHub Actions vérifie les liens Markdown. Son succès ne contrôle pas la fidélité au manuel ONU, les calculs statistiques, la validité des seuils, les définitions, la conformité juridique, la confidentialité ou la qualité des procédures. Des contrôles complémentaires sont nécessaires : liens, identifiants, formules, références, cohérence des statuts et revue humaine.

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
