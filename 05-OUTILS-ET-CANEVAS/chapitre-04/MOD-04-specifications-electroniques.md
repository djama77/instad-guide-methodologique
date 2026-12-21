# MOD-04 — Cahier des spécifications électroniques

**Code :** MOD-04 · **Version :** 1.0 · **Statut :** modèle de travail à valider

## 1. Objet et périmètre
Décrire sans ambiguïté le comportement attendu du formulaire numérique afin que la programmation soit vérifiable. Le questionnaire maître (MOD-02) reste la référence du contenu ; ce document décrit son implémentation.

## 2. Environnement technique
| Champ | À renseigner |
|---|---|
| Plateforme et version | |
| Mode | CAPI / CATI / web / autre |
| Appareils et systèmes | |
| Fonctionnement hors connexion | |
| Serveur / espace de stockage | |
| Authentification et rôles | |
| Format d’export attendu | |
| Responsable technique | |

## 3. Spécification question par question
| ID | Nom de champ | Type | Libellé | Obligatoire / condition | Modalités / codes | Variable exportée |
|---|---|---|---|---|---|---|
| | | | | | | |

## 4. Filtres, répétitions et calculs
| ID règle | Déclencheur | Condition logique | Action attendue | Cas limites à tester |
|---|---|---|---|---|
| | | | | |

Écrire les conditions de façon explicite, avec noms de variables et codes. Décrire les groupes répétés (membres, parcelles, visites), les calculs automatiques, les valeurs préremplies et leur provenance.

## 5. Contrôles
| Variable / question | Condition | Type | Message à l’utilisateur | Possibilité de dérogation autorisée |
|---|---|---|---|---|
| | | Alerte / blocage | | |

Distinguer contrôles de format, de plage, de cohérence inter-questions et contrôles statistiques. Prévoir une justification et une trace lorsqu’une dérogation est permise.

## 6. Sécurité et exploitation
- Comptes individuels et rôles selon les responsabilités.
- Collecte minimale des données personnelles.
- Chiffrement en transit et au repos lorsque la plateforme le permet.
- Sauvegardes, synchronisation et gestion des conflits.
- Journalisation des opérations et des changements.
- Procédure de perte ou de compromission d’un appareil.
- Politique de conservation, transfert et suppression autorisée.
- Export contrôlé et documentation des formats.

## 7. Critères d’acceptation
- [ ] Le contenu correspond à la version approuvée du MOD-02.
- [ ] Les noms et codes correspondent au MOD-03.
- [ ] Les filtres, boucles et calculs passent les cas de test.
- [ ] Les messages sont compréhensibles.
- [ ] Le fonctionnement hors connexion est vérifié si requis.
- [ ] La synchronisation et l’export sont vérifiés.
- [ ] Les rôles et protections sont testés.
- [ ] Aucune anomalie critique ne reste ouverte.

**Livrables attendus :** formulaire source, version déployable, documentation de configuration, cas de test, rapport de tests et numéro de version.
