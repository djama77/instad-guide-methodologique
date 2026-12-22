# Exigences fonctionnelles proposées — Chapitre 14

Les exigences ci-dessous décrivent les fonctions qu'un dispositif statistique de mesure du patrimoine devrait pouvoir assurer. Elles sont proposées pour la conception d'enquêtes et ne constituent pas une spécification logicielle déjà approuvée.

| ID | Exigence |
|---|---|
| PAT-001 | Définir l’unité d’analyse (ménage, personne ou les deux). |
| PAT-002 | Fixer et afficher la date de référence des actifs et passifs. |
| PAT-003 | Distinguer actifs réels, actifs financiers et passifs. |
| PAT-004 | Enregistrer l’existence et le nombre d’unités détenues pour chaque catégorie. |
| PAT-005 | Identifier le ou les détenteurs de chaque actif. |
| PAT-006 | Enregistrer la part détenue en cas de copropriété. |
| PAT-007 | Distinguer propriété juridique, détention de fait et droit d’usage. |
| PAT-008 | Permettre d’indiquer une détention partielle ou indivise. |
| PAT-009 | Enregistrer les caractéristiques nécessaires à la valorisation. |
| PAT-010 | Distinguer valeur déclarée, fourchette, valeur estimée et valeur imputée. |
| PAT-011 | Enregistrer la devise et l’unité monétaire. |
| PAT-012 | Recueillir séparément les dettes associées à un actif. |
| PAT-013 | Distinguer montant initial emprunté et capital restant dû. |
| PAT-014 | Prévenir le double comptage d’un actif ou d’une dette. |
| PAT-015 | Gérer les réponses « ne sait pas », refus et absence d’information. |
| PAT-016 | Permettre une collecte par fourchette lorsque le montant exact est inconnu. |
| PAT-017 | Contrôler les valeurs négatives ou incohérentes selon le type de variable. |
| PAT-018 | Contrôler la cohérence entre nombre d’actifs, valeurs unitaires et total déclaré. |
| PAT-019 | Calculer les sous-totaux d’actifs et de passifs de manière reproductible. |
| PAT-020 | Calculer le patrimoine net sans remplacer les valeurs sources. |
| PAT-021 | Conserver la provenance de chaque valeur et chaque correction. |
| PAT-022 | Documenter les règles d’imputation et les versions des modèles utilisés. |
| PAT-023 | Permettre l’analyse des valeurs extrêmes sans suppression automatique. |
| PAT-024 | Produire des indicateurs de non-réponse par catégorie d’actif et de passif. |
| PAT-025 | Prévoir des contrôles de confidentialité et des droits d’accès différenciés. |
| PAT-026 | Journaliser les accès et modifications aux variables patrimoniales sensibles. |
| PAT-027 | Documenter les éventuels appariements avec des sources externes et leur base juridique. |
| PAT-028 | Produire des métadonnées sur concepts, période, champ et méthode d’évaluation. |
| PAT-029 | Distinguer les biens privés, publics et collectifs. |
| PAT-030 | Permettre la désagrégation par sexe du détenteur lorsque la collecte le permet et que la diffusion est sûre. |
| PAT-031 | Préserver les données détaillées et les transformations dans des fichiers distincts et traçables. |
| PAT-032 | Produire des tableaux de qualité avant toute diffusion statistique. |

## Règles de gestion minimales

- Aucun patrimoine net ne doit être calculé si les actifs ou passifs nécessaires sont incomplets sans signaler cette limite.
- Une valeur manquante n'est jamais assimilée à zéro.
- Une valeur imputée doit conserver un indicateur de statut et une trace de méthode.
- La somme des parts de propriété doit être contrôlée, sans supposer qu'une réponse inconnue vaut zéro.
- Les données individuelles sensibles ne doivent pas figurer dans les rapports ou journaux accessibles à des personnes non habilitées.
