# Exemple complet de plan de sondage — enquête fictive auprès des ménages à Djibouti

> **Avertissement :** tous les nombres, effectifs, allocations et calculs de ce cas sont fictifs. Ils ne représentent pas des statistiques officielles et ne constituent pas un plan adopté par l'INSTAD.

## 1. Présentation et population

Enquête nationale fictive sur les conditions de vie : logement, eau et assainissement, dépenses, revenus, accès aux services, emploi et caractéristiques sociodémographiques.

Population cible illustrative : ménages ordinaires résidant sur le territoire national pendant la période de référence. Le protocole réel précisera le traitement des établissements collectifs, personnes sans logement conventionnel et situations particulières.

- Unité primaire : zone géographique.
- Unité secondaire : ménage.
- Unité d'observation : ménage et, selon les modules, ses membres.
- Unité d'analyse : ménage ou personne selon l'indicateur.

## 2. Base fictive et stratification

Hypothèse pédagogique : 200 zones de 500 ménages chacune, soit 100 000 ménages.

| Région | Ménages fictifs | Zones fictives |
|---|---:|---:|
| Djibouti-ville | 60 000 | 120 |
| Ali-Sabieh | 10 000 | 20 |
| Dikhil | 8 000 | 16 |
| Tadjourah | 9 000 | 18 |
| Obock | 5 000 | 10 |
| Arta | 8 000 | 16 |
| **Total** | **100 000** | **200** |

La stratification définitive dépend du champ, des objectifs d'estimation, des données RGPH-3 disponibles et de la précision recherchée. Aucune disponibilité ou qualité de la base RGPH-3 n'est présumée.

## 3. Taille et allocation

Hypothèse illustrative : 120 zones et 12 ménages par zone.

\[
n=120\times12=1\,440
\]

Avec un taux de réponse attendu de 90 %, le nombre moyen de questionnaires complets visé serait 1 296. Cette taille est une hypothèse de démonstration, pas le résultat d'un calcul définitif de précision.

| Région | Zones sélectionnées | Ménages sélectionnés |
|---|---:|---:|
| Djibouti-ville | 72 | 864 |
| Ali-Sabieh | 12 | 144 |
| Dikhil | 10 | 120 |
| Tadjourah | 11 | 132 |
| Obock | 6 | 72 |
| Arta | 9 | 108 |
| **Total** | **120** | **1 440** |

Cette allocation n'est pas strictement proportionnelle. Les probabilités et poids doivent donc être calculés par strate et unité.

## 4. Premier degré : sélection PPS des zones

Dans un cas simple, sans unité de certitude :
\[
\pi_{hi}^{(1)}=n_h\frac{MOS_{hi}}{\sum_i MOS_{hi}}
\]

Pour Ali-Sabieh, avec 20 zones de 500 ménages et 12 zones sélectionnées :
\[
\pi^{(1)}=\frac{12\times500}{20\times500}=0,60
\]

Avec des tailles différentes, les probabilités varient. Les unités de certitude et probabilités supérieures à 1 doivent être traitées par une méthode PPS appropriée.

## 5. Deuxième degré : tirage des ménages

Après actualisation et listage dans chaque zone sélectionnée, 12 ménages sont tirés parmi 500 :
\[
\pi^{(2)}=\frac{12}{500}=0,024
\]

La liste est figée et archivée avant le tirage. Les enquêteurs ne choisissent pas les ménages selon leur proximité ou disponibilité.

## 6. Probabilité globale et poids initial

Pour l'exemple d'Ali-Sabieh :
\[
\pi=0,60\times0,024=0,0144
\]
\[
d=\frac{1}{0,0144}\approx69,44
\]

| Région | Probabilité 1er degré | Probabilité globale | Poids initial |
|---|---:|---:|---:|
| Djibouti-ville | 0,6000 | 0,01440 | 69,44 |
| Ali-Sabieh | 0,6000 | 0,01440 | 69,44 |
| Dikhil | 0,6250 | 0,01500 | 66,67 |
| Tadjourah | 0,6111 | 0,01467 | 68,18 |
| Obock | 0,6000 | 0,01440 | 69,44 |
| Arta | 0,5625 | 0,01350 | 74,07 |

Ce tableau suppose des zones de 500 ménages et un tirage de 12 ménages par zone. Il illustre les calculs et doit être recalculé à partir des probabilités effectivement produites par le mécanisme utilisé.

## 7. Ajustement de non-réponse

Dans une cellule homogène avec 90 % de réponse :
\[
A_{NR}=\frac{1}{0,90}=1,1111
\]
Pour un poids initial de 69,44 :
\[
w=69,44\times1,1111\approx77,16
\]

Ce calcul suppose que les répondants représentent correctement les non-répondants dans la cellule. Un traitement réel distingue unités éligibles, inéligibles et d'éligibilité inconnue et examine les taux par cellules pertinentes.

## 8. Calage éventuel

Le poids final peut être représenté schématiquement par :
\[
w_i=d_i\times A_{NR,i}\times g_i
\]
où d est le poids initial, A_NR le facteur de non-réponse et g le facteur de calage sur des totaux de référence fiables.

Le calage peut utiliser des totaux par région, sexe, âge ou milieu s'ils sont adaptés à la population cible. Les méthodes finales de pondération et de variance relèvent également du chapitre 8.

## 9. Fichier d'échantillon

Champs recommandés : ID_ENQUETE, ID_REGION, NOM_REGION, ID_ZONE, ID_MENAGE, MOS_ZONE, N_MENAGES_LISTES, PROBA_DEG1, PROBA_DEG2, PROBA_GLOBALE, POIDS_INITIAL, STATUT_TERRAIN et VERSION_TIRAGE.

Le fichier opérationnel ne contient que les informations nécessaires aux équipes habilitées. Les données personnelles sont protégées.

## 10. Reproductibilité

Le dossier de tirage conserve :
1. base source et version ;
2. date de référence ;
3. règles de nettoyage ;
4. critères d'éligibilité ;
5. stratification ;
6. méthode de sélection ;
7. probabilités ;
8. code et paramètres ;
9. graine aléatoire ;
10. versions des logiciels et bibliothèques ;
11. résultat du tirage ;
12. rapport de contrôle et procès-verbal.

### Exemple R illustratif

Le code ci-dessous illustre un tirage systématique PPS avec le package sampling. Il doit être adapté et testé sur la base réelle ; les probabilités, unités de certitude et contraintes de la méthode doivent être vérifiées.

    library(sampling)
    set.seed(20271201)
    base_as <- subset(base_zones, REGION == "Ali-Sabieh")
    n_zones <- 12
    pik <- n_zones * base_as$MOS / sum(base_as$MOS)
    stopifnot(all(pik > 0), all(pik <= 1))
    tirage <- UPsystematic(pik = pik)
    echantillon_as <- base_as[tirage == 1, ]

## 11. Contrôles avant transmission au terrain

- identifiants uniques ;
- rattachement territorial valide ;
- nombre de grappes et de ménages conforme ;
- probabilités renseignées et cohérentes ;
- poids initiaux recalculables ;
- doublons examinés ;
- unités hors champ documentées ;
- version de la base archivée ;
- code et graine conservés ;
- géolocalisation contrôlée ;
- validation méthodologique enregistrée.

## 12. Ménages introuvables et remplacements

Un ménage introuvable n'est pas automatiquement remplacé par le ménage voisin. Le statut est documenté : adresse erronée, déplacement, logement détruit ou vacant, refus, absence temporaire ou éligibilité inconnue.

Toute procédure de réserve ou de remplacement doit être définie avant la collecte, intégrée au plan et appliquée sans choix discrétionnaire des enquêteurs.

## 13. Responsabilités fonctionnelles proposées

- Autorité compétente : autorisation selon les règles applicables.
- Responsable d'enquête : coordination du dossier.
- Statisticien d'échantillonnage : conception et calcul.
- Équipe cartographique : vérification géographique.
- Bureaux régionaux : actualisation et signalement selon mandat.
- Service informatique : sécurité, versions et sauvegardes.
- Collecte : application du fichier validé.
- Fonction qualité : contrôles et traçabilité.

Cette répartition est indicative et doit être alignée sur l'organisation officielle.

## 14. Conclusion

Cet exemple illustre la chaîne d'un plan à deux degrés. Il ne remplace ni une étude de précision, ni le diagnostic d'une base réelle, ni la validation du plan par les responsables compétents. Tous les nombres sont fictifs.