# Exigences fonctionnelles et non fonctionnelles — Collecte

## 1. Principes
Le système de collecte doit soutenir le protocole validé, protéger les données et rendre les opérations traçables. Les exigences ci-dessous sont des spécifications proposées.

## 2. Exigences fonctionnelles

| ID | Exigence | Critère de vérification |
|---|---|---|
| EF-01 | Gestion des opérations | Créer une fiche d'enquête avec version, calendrier et responsable |
| EF-02 | Gestion des unités | Importer les unités autorisées avec identifiants uniques |
| EF-03 | Affectations | Attribuer les unités aux équipes avec historique |
| EF-04 | Gestion des utilisateurs | Comptes individuels et rôles différenciés |
| EF-05 | Questionnaire | Distribuer une version approuvée et identifiable |
| EF-06 | Mode hors ligne | Enregistrer sans réseau et synchroniser ensuite |
| EF-07 | Contrôles | Appliquer filtres, contraintes et alertes documentées |
| EF-08 | Contacts | Enregistrer chaque tentative et son résultat |
| EF-09 | Paradata | Capturer les traces prévues dans le protocole |
| EF-10 | Incidents | Déclarer, affecter, suivre et clôturer les incidents |
| EF-11 | Supervision | Examiner les formulaires et documenter les observations |
| EF-12 | Backcheck | Gérer un échantillon de vérification distinct et contrôlé |
| EF-13 | Tableau de bord | Produire indicateurs par période, zone et équipe |
| EF-14 | Corrections | Tracer toute correction, auteur, date et justification |
| EF-15 | Export | Exporter les données selon formats et droits autorisés |
| EF-16 | Métadonnées | Documenter méthode, versions, couverture et déviations |
| EF-17 | Archivage | Préparer paquet final et journal d'archivage |
| EF-18 | Audit | Conserver les journaux d'accès et opérations sensibles |

## 3. Exigences non fonctionnelles
- **Sécurité :** authentification, contrôle d'accès par rôle, chiffrement en transit et au repos lorsque disponible, gestion des appareils perdus.
- **Confidentialité :** minimisation, séparation des identifiants et réponses, accès selon besoin.
- **Disponibilité :** mode dégradé documenté, sauvegardes et reprise.
- **Interopérabilité :** formats d'échange documentés et identifiants stables.
- **Traçabilité :** historique des versions, affectations, synchronisations et corrections.
- **Ergonomie :** interfaces utilisables par des agents formés, y compris en conditions terrain.
- **Performance :** capacité testée au regard du volume réel de l'opération.
- **Maintenabilité :** documentation, gestion des versions et tests de régression.

## 4. Règles métier essentielles
1. Un formulaire doit être rattaché à une unité autorisée.
2. Un agent ne peut modifier l'échantillon.
3. Une substitution nécessite une décision documentée conforme au protocole.
4. Un formulaire finalisé ne peut être modifié sans trace.
5. Une alerte n'entraîne pas automatiquement le rejet d'une observation.
6. Les exports contenant des données identifiantes sont restreints.
7. Les versions du questionnaire et des traductions sont identifiables.
8. Les tableaux de bord affichent les définitions et dates de mise à jour.

## 5. Tests d'acceptation
Tester au minimum : import de l'échantillon, affectation, formulaire test, filtres, fonctionnement hors ligne, synchronisation, perte de connexion, doublon de soumission, droits, révocation d'accès, sauvegarde/restauration, export, journal d'audit et tableau de bord.
