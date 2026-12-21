# Exigences fonctionnelles proposées — Pondération

Ces exigences décrivent les capacités qu’un dispositif de production statistique pourrait devoir prendre en charge. Elles ne constituent pas un cahier de développement validé ni une décision d’architecture informatique.

| ID | Exigence proposée | Critère de vérification |
|---|---|---|
| EF08-01 | Enregistrer la population cible et l’unité d’analyse | Définition et version consultables |
| EF08-02 | Importer le plan de sondage documenté | Plan, strates, degrés et unités identifiés |
| EF08-03 | Enregistrer les probabilités de sélection à chaque degré | Probabilités positives, traçables et contrôlées |
| EF08-04 | Calculer les poids de base | Poids égal à l’inverse de la probabilité finale d’inclusion |
| EF08-05 | Gérer les unités sélectionnées et leur statut final | Statuts exhaustifs et mutuellement contrôlés |
| EF08-06 | Identifier les éligibilités inconnues | Liste et taux par groupe disponibles |
| EF08-07 | Paramétrer un ajustement d’éligibilité | Méthode, groupes et facteurs conservés |
| EF08-08 | Calculer les taux de réponse | Dénominateur et règles de classification documentés |
| EF08-09 | Construire des classes d’ajustement | Règles de regroupement et effectifs contrôlés |
| EF08-10 | Estimer des propensions de réponse si nécessaire | Modèle, variables, diagnostics et prédictions archivés |
| EF08-11 | Importer des totaux auxiliaires | Source, date, définition, unité et couverture renseignées |
| EF08-12 | Contrôler la compatibilité des totaux | Rapport de comparabilité produit avant calage |
| EF08-13 | Réaliser un calage paramétrable | Contraintes et méthode enregistrées |
| EF08-14 | Contrôler les poids extrêmes | Distribution et unités influentes identifiées |
| EF08-15 | Encadrer une éventuelle opération de trimming | Autorisation, seuils et effets documentés |
| EF08-16 | Produire des diagnostics par strate et domaine | Tableaux avant/après disponibles |
| EF08-17 | Gérer des poids distincts par unité d’analyse | Dictionnaire des poids et populations associés |
| EF08-18 | Conserver les versions intermédiaires et finales | Historique reproductible sans écrasement |
| EF08-19 | Générer un rapport méthodologique | Étapes, formules, sources, diagnostics et limites inclus |
| EF08-20 | Exporter les poids finaux avec métadonnées | Variables, unités et règles d’usage clairement décrites |
| EF08-21 | Préparer les paramètres d’estimation de variance | Strates, grappes et options de réplication documentées |
| EF08-22 | Contrôler les droits d’accès | Journal des accès et restrictions disponibles |
| EF08-23 | Interdire les modifications manuelles non tracées | Toute intervention est identifiée, justifiée et approuvée |
| EF08-24 | Assurer la reproductibilité du calcul | Code, versions, paramètres et journaux archivés |

## Règles de contrôle

- Aucun poids final ne doit être produit si les probabilités d’inclusion sont absentes ou incohérentes, sauf méthode alternative explicitement qualifiée et validée.
- Les totaux de calage doivent être accompagnés de leurs métadonnées.
- Les poids finaux doivent être distincts des poids intermédiaires.
- Les opérations de normalisation, d’arrondi ou de trimming doivent être bloquées par défaut et soumises à justification.
- Les calculs doivent être exécutables à nouveau à partir des mêmes données et paramètres.
- L’IA peut assister la documentation ou signaler des anomalies, mais ne décide pas seule des poids, des seuils ni de la méthode.
