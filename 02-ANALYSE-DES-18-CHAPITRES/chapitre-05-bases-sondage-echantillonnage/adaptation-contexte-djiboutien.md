# Chapitre 5 — Adaptation au contexte djiboutien

**Statut :** propositions méthodologiques à examiner. Ce document ne constitue pas une décision institutionnelle ni une procédure officiellement approuvée par l'INSTAD.

## 1. Contexte territorial et statistique

La conception des bases et plans de sondage doit tenir compte de la concentration de la population dans l'agglomération de Djibouti, des caractéristiques des régions intérieures, de la dispersion de certaines localités, de la mobilité des ménages et des différences d'accessibilité.

Les six régions — Djibouti-ville, Ali-Sabieh, Dikhil, Tadjourah, Obock et Arta — peuvent constituer un premier niveau de stratification à étudier. La stratification définitive dépend des objectifs d'estimation, des données disponibles et de la précision recherchée.

## 2. Diagnostic des sources nationales

Les sources à inventorier peuvent comprendre les données et référentiels du RGPH-3, la cartographie statistique, les bases d'enquêtes antérieures, les registres administratifs accessibles sous autorisation, les informations géographiques et les actualisations de terrain.

Aucune source ne doit être présumée disponible, exhaustive ou directement utilisable. Le diagnostic examine le champ, les définitions, la date, le niveau géographique, les identifiants, les mesures de taille, les conditions d'accès et la confidentialité.

### 2.1 Évaluation du RGPH-3
Avant toute utilisation, vérifier : disponibilité des fichiers ; détail géographique ; qualité des identifiants ; couverture ; mesures de taille ; changements territoriaux ; évolution démographique depuis le dénombrement ; conditions d'accès ; possibilités d'actualisation.

Un rapport de diagnostic doit précéder toute décision de constitution d'une base maîtresse.

## 3. Architecture géographique à étudier

Architecture fonctionnelle possible :
1. territoire national ;
2. régions et subdivisions territoriales officielles ;
3. zones statistiques ou unités primaires ;
4. logements et ménages listés dans les zones.

Les identifiants doivent être uniques, stables, documentés et compatibles avec les nomenclatures officielles. Les exemples d'identifiants d'un outil ne remplacent pas les identifiants institutionnels sans décision formelle.

Chaque changement de limite, création, fusion, subdivision ou changement de statut doit être journalisé avec date, source, ancienne et nouvelle valeur et validation.

## 4. Rôle des services centraux et des bureaux régionaux

La conception du plan, le calcul des probabilités et la validation du tirage relèvent des fonctions méthodologiques compétentes selon l'organisation officielle.

Les bureaux régionaux peuvent contribuer à signaler les nouvelles zones, vérifier les informations géographiques, participer au listage selon protocole, documenter les unités introuvables ou hors champ et transmettre des anomalies justifiées.

Ils ne doivent pas sélectionner librement les ménages selon leur proximité ou accessibilité. Les modifications de la base nationale doivent être contrôlées et validées.

### 4.1 Contribution possible du Bureau Régional Sud
Pour Ali-Sabieh et Dikhil, le bureau régional pourrait participer à des opérations pilotes de vérification géographique et de listage, sous mandat. Il pourrait repérer de nouvelles constructions, vérifier les localités, signaler les logements vacants et documenter les unités non retrouvées. Cette contribution ne confère pas le pouvoir de modifier la base de référence ou de procéder au tirage sans habilitation.

## 5. Processus proposé d'actualisation

1. Réception d'une base de référence versionnée.
2. Diagnostic des lacunes, doublons et informations obsolètes.
3. Préparation des instructions, zones et outils.
4. Vérification régionale par les équipes habilitées.
5. Transmission des anomalies et justificatifs.
6. Examen et validation des corrections.
7. Publication et archivage d'une nouvelle version.
8. Autorisation du tirage sur la base validée.

La fiche d'anomalie contient un identifiant, la zone, le type et la description, la source, la date, les preuves, la correction proposée, la décision, le validateur et la version de base.

## 6. Méthodes à examiner selon l'enquête

- **Enquêtes nationales ménages :** plan stratifié à plusieurs degrés, PPS si les mesures de taille sont fiables, listage actualisé puis tirage des ménages.
- **Enquêtes régionales :** population et base propres au champ, domaines et précision définis, poids spécifiques à l'opération.
- **Enquêtes entreprises :** répertoires d'entreprises ou d'établissements ; une base aréolaire de ménages n'est pas adaptée par défaut.
- **Populations mobiles ou déplacées :** bases spécifiques, méthodes de localisation ou plans multi-bases, confidentialité renforcée ; articulation avec le chapitre 16.
- **Enquêtes répétées :** coordination, rotation ou base maîtresse selon périodicité, ressources et données.

## 7. Faisabilité d'une base maîtresse nationale

Une base maîtresse pourrait coordonner plusieurs enquêtes ménages sans imposer le même échantillon à toutes les opérations.

Prérequis : diagnostic de la base géographique ; inventaire des besoins ; capacité d'actualisation ; gouvernance et droits d'accès ; gestion des versions ; estimation des coûts ; validation institutionnelle.

Approche progressive : diagnostic, harmonisation des identifiants, test pilote, évaluation, extension puis actualisation régulière.

## 8. Architecture fonctionnelle indicative — INSTAD-SAMPLING

Modules possibles :
1. gestion des bases et versions ;
2. référentiel géographique ;
3. stratification et allocation ;
4. calcul de taille ;
5. tirage reproductible ;
6. probabilités et poids initiaux ;
7. contrôle qualité et validation ;
8. rapports et archivage.

L'IA peut assister la détection d'anomalies, la comparaison de versions et la documentation. Elle ne doit pas supprimer automatiquement des unités, modifier la population cible, exclure une zone, choisir les probabilités ou valider un tirage. Toute décision statistique reste sous responsabilité humaine.

## 9. Indicateurs proposés

| Code | Indicateur | Calcul ou définition |
|---|---|---|
| BS-01 | Identifiants uniques | Identifiants uniques / enregistrements |
| BS-02 | Doublons détectés | Doublons / enregistrements |
| BS-03 | Zones vérifiées | Zones vérifiées / zones prévues |
| BS-04 | Zones avec MOS | Zones avec mesure de taille / zones totales |
| BS-05 | Anomalies traitées | Anomalies clôturées / anomalies enregistrées |
| EC-01 | Respect du nombre de grappes | Grappes sélectionnées / grappes prévues |
| EC-02 | Respect du nombre de ménages | Ménages sélectionnés / ménages prévus |
| EC-03 | Probabilités renseignées | Unités avec probabilités / unités sélectionnées |
| EC-04 | Reproductibilité | Tirages reproduits / tirages testés |
| EC-05 | Dossiers complets | Dossiers complets / dossiers contrôlés |
| EC-06 | Taux de réponse | Répondants éligibles / unités éligibles sélectionnées |

Les cibles sont à définir selon les opérations et les capacités de mesure.

## 10. Risques et mesures de maîtrise

| Risque | Mesure proposée |
|---|---|
| Base non actualisée | Diagnostic et actualisation |
| MOS erronée | Vérification et documentation |
| Sélection discrétionnaire | Tirage documenté et reproductible |
| Modification non contrôlée | Gestion des versions et journal d'audit |
| Nombre insuffisant de grappes | Analyse de précision et de DEFF |
| Non-réponse élevée | Suivi par cellule et ajustements justifiés |
| Mauvaise transmission régionale | Protocoles et formats communs |
| Accès non autorisé | Habilitations et protection des données |
| IA non contrôlée | Validation humaine obligatoire |

## 11. Feuille de route indicative

1. Diagnostic national des bases et conditions d'accès.
2. Examen des nomenclatures et identifiants.
3. Expérimentation de vérification et de listage dans un périmètre pilote, si faisable.
4. Évaluation des résultats, coûts et effets méthodologiques.
5. Harmonisation progressive des procédures.
6. Développement informatique après stabilisation des besoins.

Aucun calendrier ni engagement budgétaire n'est fixé ici.

## 12. Conclusion

L'amélioration des plans de sondage nécessite une base fiable, des méthodes adaptées à chaque enquête, des responsabilités claires entre services centraux et bureaux régionaux et une traçabilité complète. La base maîtresse nationale et INSTAD-SAMPLING sont des pistes à étudier, non des décisions déjà prises.