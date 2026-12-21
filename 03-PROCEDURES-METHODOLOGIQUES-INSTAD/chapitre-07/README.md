# PROC-07 — Procédure proposée de traitement des données d’enquête

**Version :** 0.1 — projet de travail  
**Statut :** à examiner et à valider par les autorités compétentes de l’INSTAD  
**Champ :** enquêtes auprès des ménages et des individus ; adaptation nécessaire pour les autres opérations.

## 1. Objet

Définir une séquence commune et traçable pour réceptionner, intégrer, contrôler, corriger, coder, imputer, transformer, valider, documenter et archiver les données d’une enquête.

## 2. Conditions préalables

Avant le début de la collecte, le responsable de traitement s’assure que sont disponibles :
- le plan de traitement et le calendrier des lots ;
- le dictionnaire initial des données ;
- les identifiants et règles d’intégration ;
- les nomenclatures et manuels de codification ;
- les règles de contrôle, d’édition et d’imputation ;
- les profils d’accès et l’environnement de stockage ;
- les scripts et jeux de tests ;
- le plan de livraison et d’archivage.

## 3. Déroulement

### Phase A — Réception

1. Identifier l’enquête, le lot, la zone ou période, la source et la version du formulaire.
2. Enregistrer la réception.
3. Vérifier la lisibilité, le format, la taille et la présence des fichiers attendus.
4. Conserver le fichier brut en lecture seule dans l’espace autorisé.
5. Émettre un rapport d’intégrité et signaler les anomalies de transmission.

**Point de contrôle A :** aucun lot n’est intégré avant que son origine, sa version et son intégrité soient établies.

### Phase B — Intégration

1. Charger les fichiers dans l’environnement de traitement autorisé.
2. Vérifier les identifiants, doublons et unités attendues.
3. Intégrer les fichiers auxiliaires sur la base de clés documentées.
4. Produire un bilan d’appariement.
5. Isoler les cas non appariés pour examen.

**Point de contrôle B :** toute perte, duplication ou correspondance incertaine doit être expliquée avant de poursuivre.

### Phase C — Contrôle et édition

1. Exécuter les contrôles structurels, de plage, de cohérence et de plausibilité.
2. Classer les anomalies selon leur gravité et leur impact.
3. Déterminer si une vérification terrain est possible et pertinente.
4. Documenter la décision pour chaque anomalie traitée.
5. Conserver la valeur initiale et la valeur retenue.
6. Faire valider les corrections sensibles ou ambiguës.

**Point de contrôle C :** aucune correction ne doit être silencieuse ni dépourvue de justification.

### Phase D — Codification

1. Identifier les réponses ouvertes et les variables à classer.
2. Appliquer les nomenclatures prévues et leur version.
3. Former les codeurs sur le manuel et les exemples.
4. Effectuer un contrôle de cohérence et, si nécessaire, un double codage.
5. Arbitrer les divergences et enregistrer les décisions.
6. Protéger les verbatim lorsque leur contenu peut identifier une personne.

**Point de contrôle D :** la version du codebook doit correspondre aux codes présents dans le fichier.

### Phase E — Imputation et variables dérivées

1. Produire le profil des valeurs manquantes et incohérentes.
2. Justifier la nécessité d’imputer chaque variable concernée.
3. Faire approuver la méthode et les variables auxiliaires.
4. Exécuter l’imputation sur une version identifiée.
5. Marquer les valeurs imputées et produire le rapport correspondant.
6. Créer les variables dérivées dans de nouveaux champs.
7. Tester les formules et documenter les versions de scripts.

**Point de contrôle E :** les valeurs observées, corrigées et imputées doivent pouvoir être distinguées.

### Phase F — Validation du fichier final

1. Rejouer les contrôles de structure et de cohérence.
2. Vérifier les indicateurs prioritaires et les distributions.
3. Comparer les résultats à des sources externes lorsque cela est pertinent.
4. Contrôler les identifiants directs et les variables sensibles.
5. Séparer fichier de travail, fichier analytique et fichier de diffusion.
6. Obtenir les validations prévues dans le plan de l’enquête.

**Point de contrôle F :** le fichier final est accompagné d’un rapport de validation et de ses métadonnées.

### Phase G — Archivage et clôture

1. Archiver les fichiers, scripts, journaux, dictionnaires et rapports autorisés.
2. Vérifier les droits d’accès.
3. Appliquer les règles de conservation et de suppression.
4. Tester la restauration d’une sauvegarde selon le plan établi.
5. Produire une fiche de clôture du traitement.

## 4. Gestion des incidents

Tout incident relatif à une perte de données, une divulgation, une corruption, une modification non autorisée ou une anomalie majeure doit être enregistré et signalé selon le circuit institutionnel applicable. Les opérations concernées peuvent être suspendues jusqu’à évaluation du risque et décision de reprise.

## 5. Dossier de preuve

Le dossier de traitement comprend au minimum :
- registre de réception ;
- rapports d’intégrité et d’intégration ;
- règles de contrôle ;
- journal des anomalies et corrections ;
- codebook et rapport de codification ;
- rapport d’imputation ;
- scripts et versions ;
- dictionnaire final ;
- rapport de validation ;
- fiche d’archivage et de clôture.

## 6. Responsabilités

Les fonctions de traitement, de validation thématique, de sécurité et d’autorisation de diffusion doivent être attribuées par le plan de l’enquête. Cette procédure ne crée pas de nouveaux postes ni de délégation de signature.

## 7. Références

- Manuel ONU 2026, chapitre 7, sections 7.1 à 7.11.
- UNECE, GSBPM 5.2, phase 5 « Process ».
- UN NQAF Manual 2019.

**Important :** cette procédure est une proposition méthodologique. Elle ne devient applicable qu’après examen et validation formelle par l’autorité compétente.
