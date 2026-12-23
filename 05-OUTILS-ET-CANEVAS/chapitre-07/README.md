# Chapitre 7 — Outils et canevas de traitement des données

**Statut :** modèles de travail à adapter à chaque enquête.

## Outil 1 — Registre de réception des lots

| Champ | Description |
|---|---|
| Identifiant enquête | Code unique de l’opération |
| Identifiant lot | Code du lot reçu |
| Source / équipe | Origine autorisée |
| Zone ou période | Couverture du lot |
| Date et heure de réception | Horodatage |
| Version du formulaire | Version utilisée |
| Nombre d’enregistrements | Volume déclaré et volume constaté |
| Fichiers attendus / reçus | Contrôle de complétude |
| Intégrité | Conforme / anomalie / en attente |
| Responsable de réception | Fonction ou identifiant professionnel |
| Décision | Accepté / rejeté / à compléter |

## Outil 2 — Fiche de contrôle d’intégrité et d’intégration

| Contrôle | Résultat attendu | Résultat observé | Statut | Commentaire / action |
|---|---|---|---|---|
| Fichiers attendus présents |  |  |  |  |
| Variables obligatoires présentes |  |  |  |  |
| Identifiants valides |  |  |  |  |
| Unicité des identifiants |  |  |  |  |
| Doublons inter-lots |  |  |  |  |
| Relations ménage-individu |  |  |  |  |
| Appariement des fichiers auxiliaires |  |  |  |  |
| Enregistrements non appariés |  |  |  |  |

## Outil 3 — Journal des anomalies et corrections

| ID anomalie | ID cas pseudonymisé | Variable | Type d’anomalie | Valeur initiale | Décision / valeur retenue | Justification | Auteur | Validateur | Date |
|---|---|---|---|---|---|---|---|---|---|

Ne pas inscrire de nom, numéro de téléphone, adresse précise ou autre identifiant direct dans ce journal si un identifiant pseudonymisé suffit.

## Outil 4 — Manuel de codification

Chaque variable à coder doit avoir une fiche comprenant :
- nom et libellé de la variable ;
- question source et consigne ;
- nomenclature et version ;
- catégories et codes autorisés ;
- règles de codage ;
- exemples de verbatim ;
- cas limites et modalités « autre » ;
- règles d’arbitrage ;
- nom/version du manuel et date de validation.

## Outil 5 — Rapport d’imputation

| Variable | Motif des valeurs manquantes | Nombre éligible | Nombre imputé | Méthode | Variables auxiliaires | Limites | Validateur |
|---|---|---:|---:|---|---|---|---|

Le rapport doit également préciser les contrôles avant et après imputation, la manière d’identifier les valeurs imputées et l’effet potentiel sur les résultats.

## Outil 6 — Fiche de variable dérivée

| Élément | Contenu |
|---|---|
| Nom et libellé |  |
| Définition statistique |  |
| Variables sources |  |
| Formule / règle |  |
| Traitement des valeurs manquantes |  |
| Codes et modalités |  |
| Tests réalisés |  |
| Version du script |  |
| Validation thématique |  |

## Outil 7 — Fiche de validation du fichier final

- [ ] Les fichiers attendus sont présents.
- [ ] Les identifiants et relations entre unités sont contrôlés.
- [ ] Les anomalies critiques sont résolues ou documentées.
- [ ] Les éditions sont traçables.
- [ ] Les codifications sont documentées.
- [ ] Les imputations sont identifiées et rapportées.
- [ ] Les variables dérivées sont testées.
- [ ] Les indicateurs clés ont été recalculés et examinés.
- [ ] Les variables identifiantes sont retirées ou séparées selon les règles.
- [ ] Le dictionnaire et les métadonnées correspondent au fichier livré.
- [ ] Les scripts et journaux permettent la reproduction.
- [ ] Les validations requises sont enregistrées.

## Outil 8 — Fiche d’archivage

| Élément | Information |
|---|---|
| Enquête / version |  |
| Nom du fichier |  |
| Type | Brut / intermédiaire / analytique / diffusion / métadonnées |
| Date d’archivage |  |
| Responsable |  |
| Emplacement autorisé |  |
| Niveau de sensibilité |  |
| Profils d’accès |  |
| Durée de conservation applicable |  |
| Sauvegarde vérifiée |  |
| Date de révision / suppression prévue |  |

## Consignes d’utilisation

- Adapter les champs au plan de l’enquête.
- Éviter les identifiants directs dans les journaux de travail.
- Ne jamais écraser le fichier brut.
- Versionner les dictionnaires, nomenclatures et scripts.
- Faire valider les décisions d’imputation et les fichiers finaux par les personnes habilitées.
- Ne pas considérer la complétude des canevas comme une preuve suffisante de qualité statistique.
