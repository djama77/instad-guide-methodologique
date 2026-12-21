# Chapitre 7 — Exigences fonctionnelles proposées

**Statut :** exigences de référence pour concevoir ou évaluer un dispositif de traitement ; à valider selon chaque enquête et les systèmes autorisés.

| ID | Domaine | Exigence fonctionnelle | Critère de vérification |
|---|---|---|---|
| FONC-07-01 | Réception | Enregistrer chaque lot reçu avec date, source, enquête, version et responsable | Registre de réception consultable |
| FONC-07-02 | Intégrité | Contrôler la présence des fichiers, modules, variables et formats attendus | Rapport d’intégrité généré |
| FONC-07-03 | Identifiants | Vérifier la validité, l’unicité et la cohérence des identifiants | Liste des anomalies d’identification |
| FONC-07-04 | Doublons | Détecter les doublons exacts et les cas suspects selon des règles documentées | Rapport de doublons avec décision |
| FONC-07-05 | Lots | Gérer les traitements par lots et empêcher les doubles intégrations | Historique des lots et contrôles croisés |
| FONC-07-06 | Intégration | Relier les fichiers sur des clés définies et contrôler les cardinalités | Bilan d’appariement et de non-appariement |
| FONC-07-07 | Contrôles | Exécuter des contrôles structurels, de plage, de cohérence et de plausibilité | Résultats horodatés et reproductibles |
| FONC-07-08 | Édition | Enregistrer chaque correction sans écraser la valeur initiale | Journal avant/après, motif et auteur |
| FONC-07-09 | Arbitrage | Permettre une revue humaine des anomalies critiques ou ambiguës | Décision et validateur enregistrés |
| FONC-07-10 | Codification | Gérer les nomenclatures, versions et manuels de codification | Codebook versionné |
| FONC-07-11 | Codage assisté | Permettre un codage assisté tout en signalant les cas à valider | Échantillon de contrôle et taux d’accord |
| FONC-07-12 | Imputation | Appliquer uniquement des méthodes documentées et autorisées | Rapport des variables et valeurs imputées |
| FONC-07-13 | Variables dérivées | Créer de nouvelles variables à partir de règles versionnées | Scripts, définitions et tests disponibles |
| FONC-07-14 | Fichiers finaux | Générer des fichiers distincts selon les usages et niveaux d’accès | Fichiers analytiques et diffusion contrôlés |
| FONC-07-15 | Confidentialité | Séparer ou supprimer les identifiants selon les règles de protection | Contrôle des champs identifiants |
| FONC-07-16 | Métadonnées | Produire dictionnaire, codebook et documentation du traitement | Documentation liée à la version livrée |
| FONC-07-17 | Traçabilité | Conserver versions, scripts, journaux et paramètres d’exécution | Reproduction d’un traitement possible |
| FONC-07-18 | Archivage | Appliquer les règles de stockage, sauvegarde, restauration et conservation | Test de restauration et registre d’archives |
| FONC-07-19 | Qualité | Calculer les indicateurs de qualité du traitement | Tableau de bord ou rapport daté |
| FONC-07-20 | IA | Encadrer tout usage d’IA par tests, contrôle humain et règles de sécurité | Dossier d’évaluation et validation humaine |

## Exigences non fonctionnelles transversales

- **Sécurité :** authentification, autorisations par profil, journalisation et chiffrement lorsque disponible.
- **Confidentialité :** accès limité au besoin d’en connaître ; aucune transmission de microdonnées sensibles vers un service externe non autorisé.
- **Reproductibilité :** scripts versionnés, paramètres conservés, versions de logiciels documentées.
- **Interopérabilité :** formats ouverts ou documentés, encodage explicite, nomenclatures et métadonnées cohérentes.
- **Robustesse :** gestion des interruptions, reprise des lots et détection des imports répétés.
- **Maintenabilité :** règles lisibles, documentation, tests et transfert de compétences.

## Critères d’acceptation d’un dispositif

Un dispositif ne peut être considéré comme opérationnel pour une enquête qu’après :
1. test sur données fictives ou pilotes ;
2. vérification de chaque exigence applicable ;
3. revue des règles de contrôle et d’édition ;
4. test de reproduction du fichier final ;
5. validation des fichiers et métadonnées par les responsables habilités ;
6. examen des risques de confidentialité et de sécurité.

Ces exigences ne constituent pas une spécification logicielle exhaustive ni une décision d’achat ou de déploiement.
