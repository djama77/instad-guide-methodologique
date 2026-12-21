# Chapitre 7 — Indicateurs de qualité du traitement

**Statut :** propositions d’indicateurs. Les seuils d’alerte doivent être définis selon le plan d’enquête, la structure des données et les risques ; aucun seuil universel n’est imposé ici.

| ID | Indicateur | Formule / définition | Interprétation et précaution |
|---|---|---|---|
| IND-07-01 | Taux de lots reçus conformes | Lots conformes à la réception / lots reçus × 100 | Mesure la conformité initiale ; définir les critères de conformité avant la collecte |
| IND-07-02 | Taux de couverture des variables attendues | Variables attendues présentes / variables attendues × 100 | À calculer par lot et module ; ne remplace pas le contrôle des valeurs |
| IND-07-03 | Taux d’identifiants invalides | Enregistrements avec identifiant invalide / enregistrements contrôlés × 100 | Distinguer identifiant manquant, format invalide et clé non reconnue |
| IND-07-04 | Taux de doublons confirmés | Enregistrements confirmés comme doublons / enregistrements contrôlés × 100 | Ne pas assimiler les doublons suspects aux doublons confirmés |
| IND-07-05 | Taux d’appariement | Unités appariées avec succès / unités devant être appariées × 100 | Publier aussi le nombre de cas non appariés et les causes |
| IND-07-06 | Taux d’anomalies détectées | Enregistrements avec au moins une anomalie / enregistrements contrôlés × 100 | Indicateur de détection, pas mesure directe de mauvaise qualité |
| IND-07-07 | Taux de résolution des anomalies | Anomalies résolues et documentées / anomalies à traiter × 100 | Distinguer résolution, acceptation justifiée et attente |
| IND-07-08 | Taux de corrections | Valeurs corrigées / valeurs contrôlées × 100 | Une hausse peut traduire un problème de collecte ou un contrôle plus sensible |
| IND-07-09 | Taux de valeurs imputées | Valeurs imputées / valeurs éligibles à l’imputation × 100 | Calculer par variable et par sous-population ; documenter la méthode |
| IND-07-10 | Taux de codification validée | Réponses ouvertes codées et validées / réponses ouvertes à coder × 100 | Ajouter un indicateur d’accord intercodeurs si double codage |
| IND-07-11 | Taux de valeurs dérivées testées | Variables dérivées ayant passé les tests / variables dérivées prévues × 100 | Définir les tests par formule et domaine |
| IND-07-12 | Taux de documentation complète | Variables livrées avec métadonnées obligatoires / variables livrées × 100 | Vérifier la correspondance avec le fichier final |
| IND-07-13 | Taux de reproductibilité | Exécutions de contrôle reproduisant les résultats attendus / exécutions testées × 100 | Les différences d’environnement doivent être documentées |
| IND-07-14 | Délai de traitement | Date de validation du fichier final − date de réception du dernier lot | Analyser par enquête et par lot ; préciser les jalons |
| IND-07-15 | Taux de conformité de confidentialité | Contrôles de confidentialité réussis / contrôles effectués × 100 | Toute fuite critique exige un traitement immédiat, quel que soit le taux global |

## Règles de calcul et de présentation

1. Toujours indiquer la période, le lot, le module et la population concernés.
2. Afficher le numérateur et le dénominateur avec le pourcentage.
3. Ne pas agréger des indicateurs de nature différente sans justification.
4. Séparer les anomalies détectées des erreurs confirmées.
5. Définir les seuils d’alerte avant l’analyse des résultats, et les justifier.
6. Conserver les historiques pour observer l’évolution de la qualité.
7. Associer les indicateurs à des actions correctives et à un responsable.

## Indicateurs complémentaires recommandés selon les enquêtes

- taux de valeurs manquantes par variable ;
- taux de valeurs hors domaine ;
- taux de cohérence réussie entre variables ;
- taux de cas nécessitant un arbitrage humain ;
- taux d’édition sélective et part des cas prioritaires ;
- taux de divergence entre codage automatique et codage expert ;
- taux de réouverture d’une anomalie déjà résolue ;
- nombre de modifications du fichier final après validation.

**Précaution :** un indicateur de qualité ne doit pas devenir un objectif chiffré isolé susceptible d'encourager des corrections artificielles ou la suppression injustifiée de cas.
