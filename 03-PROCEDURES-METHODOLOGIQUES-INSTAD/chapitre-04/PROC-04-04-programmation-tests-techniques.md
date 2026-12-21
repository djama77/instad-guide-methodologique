# PROC-04-04 — Programmation et tests techniques du questionnaire électronique

**Version :** 1.0 · **Statut :** proposition méthodologique à valider

## 1. Objet
Assurer que le formulaire électronique reproduit fidèlement le questionnaire approuvé et fonctionne de manière fiable dans les conditions prévues de collecte.

## 2. Entrées nécessaires
- questionnaire maître identifié et validé pour programmation ;
- dictionnaire des variables ;
- traductions approuvées ;
- règles de filtres, répétitions et calculs ;
- guide enquêteur ;
- exigences de sécurité, rôles et export ;
- cahier de spécifications MOD-04.

## 3. Programmation
Le développeur traduit chaque question en champ numérique, configure les modalités, conditions, contrôles, calculs, groupes répétés et messages. Les noms de variables doivent correspondre au dictionnaire. Toute limite ou règle bloquante doit être justifiée.

## 4. Contrôles techniques
Tester au minimum :
- affichage, navigation et ordre des questions ;
- filtres, sauts et groupes répétés ;
- champs obligatoires et valeurs manquantes ;
- limites, formats, dates et unités ;
- calculs et cohérence inter-questions ;
- changement de langue ;
- sauvegarde, interruption et reprise ;
- mode hors connexion et synchronisation, si prévus ;
- gestion des comptes et permissions ;
- export, encodage et structure des données ;
- fonctionnement sur les appareils ciblés.

## 5. Tests et anomalies
Créer des cas de test reproductibles avec entrées, résultat attendu et résultat observé. Enregistrer les défauts dans MOD-08 et MOD-11. Classer les anomalies selon leur gravité et leur impact sur la collecte et les données.

## 6. Correction et non-régression
Après correction, réexécuter le test concerné et les tests liés. Identifier la nouvelle version. Ne pas déployer un formulaire comportant une anomalie critique ouverte.

## 7. Sécurité
Appliquer les rôles individuels, limiter les accès, protéger les transferts et stockages, éviter les données réelles dans les environnements de test et documenter les sauvegardes, incidents et exports. Les modalités exactes dépendent de la plateforme et des règles institutionnelles.

## 8. Critères de sortie
- Concordance avec questionnaire et dictionnaire approuvés.
- Cas de test prioritaires réussis.
- Aucune anomalie critique ouverte.
- Anomalies majeures arbitrées et documentées.
- Export contrôlé.
- Rapport de test et version déployable archivés.

## 9. Livrables
MOD-04, MOD-08, MOD-11, formulaire source, version déployable, rapport de tests et documentation d'export.

## 10. Références
MOD-03, MOD-04, MOD-08, MOD-10 et MOD-11 ; manuel UNSD 2026, chapitre 4.
